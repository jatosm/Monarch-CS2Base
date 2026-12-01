#include "viewmodel.h"

#include "core/addresses.h"
#include "core/cvar.h"
#include "core/detour.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"
#include "sdk/schema.h"

#include <windows.h>

namespace vsp::viewmodel {
namespace {
settings g_settings;

struct cvar_targets {
    std::uintptr_t x = 0, y = 0, z = 0, fov = 0;
};
cvar_targets g_targets;

bool knife_def(std::uint16_t def) {
    return def == 42 || def == 59 || (def >= 500 && def <= 526);
}

using exec_cmd_fn = void(__fastcall*)(void* self, int slot, const char* cmd, bool reliable);

void* engine_client() {
    static void* iface = nullptr;
    if (iface) return iface;

    const HMODULE engine = GetModuleHandleA("engine2.dll");
    if (!engine) return nullptr;

    using create_interface_fn = void* (*)(const char* name, int* return_code);
    const auto create =
        reinterpret_cast<create_interface_fn>(GetProcAddress(engine, "CreateInterface"));
    if (!create) return nullptr;

    int code = 0;
    iface = create("Source2EngineToClient001", &code);
    return iface;
}

std::uintptr_t exec_cmd() {
    static std::uintptr_t address = 0;
    if (!address) {
        address = pattern::find(
            "engine2.dll",
            "48 8B C4 48 89 58 ? 48 89 68 ? 48 89 70 ? 57 41 56 41 57 48 81 EC ? ? ? ? 0F 29 70 ? "
            "41 0F B6 E9");
    }
    return address;
}

bool run_command(const char* command) {
    void* self = engine_client();
    const std::uintptr_t fn = exec_cmd();
    if (!self || !fn) {
        log::write("hands: command path unavailable (engine=%p fn=%p)", self,
                   reinterpret_cast<void*>(fn));
        return false;
    }

    reinterpret_cast<exec_cmd_fn>(fn)(self, 0, command, true);
    return true;
}

constexpr int k_max_attempts = 3;
constexpr DWORD k_retry_ms = 900;

struct hand_state {
    bool armed = false;
    int wanted = -1;
    int seen = -1;
    int attempts = 0;
    DWORD last_sent = 0;
};
hand_state g_hand;

using viewbob_fn = void(__fastcall*)(std::uintptr_t, float*, float*);
viewbob_fn g_viewbob = nullptr;
bool g_viewbob_installed = false;
bool g_viewbob_attempted = false;

void __fastcall viewbob_hook(std::uintptr_t model, float* pos, float* rot) {
    if (!g_viewbob) return;
    if (!g_settings.static_hands || !pos || !rot) {
        g_viewbob(model, pos, rot);
        return;
    }

    const float p[3] = { pos[0], pos[1], pos[2] };
    const float r[3] = { rot[0], rot[1], rot[2] };

    g_viewbob(model, pos, rot);

    pos[0] = p[0];
    pos[1] = p[1];
    pos[2] = p[2];
    rot[0] = r[0];
    rot[1] = r[1];
    rot[2] = r[2];
}

void request_hand(int wanted, const char* why) {
    const char* command = wanted ? "switchhandsleft" : "switchhandsright";
    if (!run_command(command)) return;

    ++g_hand.attempts;
    g_hand.last_sent = GetTickCount();
    log::write("hands: %s -> %s (%s, try %d)", why, wanted ? "left" : "right", command,
               g_hand.attempts);
}

void restore_hand() {
    if (!g_hand.armed) return;
    g_hand.armed = false;
    g_hand.wanted = -1;
    g_hand.attempts = 0;

    const visuals::scene_state& st = visuals::state();
    if (!st.local) return;

    const bool current = visuals::rd<bool>(st.local + sch::pawn::lefthanded);
    const std::uintptr_t prefer = cvar::find("cl_prefer_lefthanded");
    const bool want_left = prefer ? cvar::get_bool_at(prefer, false) : !current;
    if (current == want_left) return;

    if (run_command(want_left ? "switchhandsleft" : "switchhandsright"))
        log::write("hands: off, back to %s", want_left ? "left" : "right");
}

void tick_hand() {
    if (!g_settings.knife_other_hand) {
        restore_hand();
        return;
    }

    const visuals::scene_state& st = visuals::state();
    const std::uintptr_t pawn = st.local;
    if (!pawn || !st.system) return;

    const int health = visuals::rd<int>(pawn + off::entity::health);
    if (health <= 0 || health > 100) return;

    const std::uintptr_t services = visuals::rd<std::uintptr_t>(pawn + off::pawn::weaponservices);
    const std::uintptr_t weapon =
        services ? visuals::entity_from_handle(
                       st.system,
                       visuals::rd<std::uint32_t>(services + off::weaponservices::activeweapon))
                 : 0;
    if (!weapon) return;

    const std::uintptr_t item_view = weapon + sch::econ::attributemanager + sch::attributes::item;
    const std::uint16_t def = visuals::rd<std::uint16_t>(item_view + sch::itemview::defindex);
    if (!def) return;

    g_hand.armed = true;

    const bool knife = knife_def(def);
    const bool knife_left = g_settings.knife_hand != 0;
    const int wanted = (knife ? knife_left : !knife_left) ? 1 : 0;
    if (wanted != g_hand.wanted) {
        g_hand.wanted = wanted;
        g_hand.attempts = 0;
        g_hand.last_sent = 0;
    }

    const int current = visuals::rd<bool>(pawn + sch::pawn::lefthanded) ? 1 : 0;
    if (current == wanted) {
        if (g_hand.attempts > 0 && current != g_hand.seen)
            log::write("hands: now %s", wanted ? "left" : "right");
        g_hand.attempts = 0;
    } else if (g_hand.attempts < k_max_attempts &&
               GetTickCount() - g_hand.last_sent > k_retry_ms) {
        request_hand(wanted, knife ? "knife" : "held weapon");
    }
    g_hand.seen = current;
}

void zero_sway(std::uintptr_t model) {
    if (!model || model < 0x10000) return;
    const float zero = 0.0f;
    visuals::write_bytes(model + sch::hudmodel::swayx, &zero, sizeof(zero));
    visuals::write_bytes(model + sch::hudmodel::swayy, &zero, sizeof(zero));
    visuals::write_bytes(model + sch::hudmodel::swayz, &zero, sizeof(zero));
}

void tick_shake() {
    if (!g_settings.static_hands || g_viewbob_installed) return;

    const visuals::scene_state& st = visuals::state();
    const std::uintptr_t pawn = st.local;
    if (!pawn || !st.system) return;
    if (visuals::rd<int>(pawn + off::entity::health) <= 0) return;

    static bool logged = false;
    {
        const std::uint32_t arms_handle = visuals::rd<std::uint32_t>(pawn + sch::pawn::hudmodelarms);
        const std::uintptr_t arms = visuals::entity_from_handle(st.system, arms_handle);
        if (!arms) return;

        zero_sway(arms);

        const std::uintptr_t node = visuals::rd<std::uintptr_t>(arms + off::entity::gamescenenode);
        int models = 0;
        for (std::uintptr_t child = node ? visuals::rd<std::uintptr_t>(node + sch::scene::child) : 0;
             child > 0x10000 && models < 8;
             child = visuals::rd<std::uintptr_t>(child + sch::scene::nextsibling)) {
            const std::uintptr_t owner = visuals::rd<std::uintptr_t>(child + sch::scene::owner);
            if (!owner || owner < 0x10000) continue;
            zero_sway(owner);
            ++models;
        }

        if (!logged && models > 0)
            log::write("shake: static hands fallback (%d hud models)", models + 1);
    }

    logged = true;
}
}

bool install_viewbob() {
    if (g_viewbob_installed) return true;
    if (g_viewbob_attempted) return false;
    if (!pattern::module_base("client.dll")) return false;
    g_viewbob_attempted = true;

    const std::uintptr_t target = pattern::find("client.dll", addr::viewmodeloffsets);
    if (!target) {
        log::write("shake: viewmodel offsets signature not found");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&viewbob_hook),
                         &original)) {
        log::write("shake: viewmodel offsets detour refused");
        return false;
    }

    g_viewbob = reinterpret_cast<viewbob_fn>(original);
    g_viewbob_installed = true;
    log::write("shake: viewmodel offsets hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

settings& cfg() { return g_settings; }

void tick() {
    tick_hand();
    tick_shake();

    if (!g_settings.enabled) return;

    if (!g_targets.x) {
        g_targets.x = cvar::find("viewmodel_offset_x");
        g_targets.y = cvar::find("viewmodel_offset_y");
        g_targets.z = cvar::find("viewmodel_offset_z");
        g_targets.fov = cvar::find("viewmodel_fov");
    }

    cvar::set_float_at(g_targets.x, g_settings.offset_x);
    cvar::set_float_at(g_targets.y, g_settings.offset_y);
    cvar::set_float_at(g_targets.z, g_settings.offset_z);
    cvar::set_float_at(g_targets.fov, g_settings.fov);
}
}
