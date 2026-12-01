#include "features/misc/tracer.h"

#include "core/detour.h"
#include "features/hud/hud.h"
#include "features/misc/deatheffect.h"
#include "features/misc/sounds.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"

#include <windows.h>

#include <cmath>
#include <cstring>

namespace vsp::tracer {

namespace {

using create_interface_fn = void*(__fastcall*)(const char* name, int* return_code);
using add_listener_fn = bool(__fastcall*)(void* self, void* listener, const char* name,
                                          bool server_side);
using fire_event_fn = void*(__fastcall*)(void* self, void* event);
using get_controller_fn = std::uintptr_t(__fastcall*)(std::uintptr_t self, const void* key);
using get_float_fn = float(__fastcall*)(std::uintptr_t self, const char* name,
                                        float default_value);
using get_int_fn = int(__fastcall*)(std::uintptr_t self, const char* name,
                                    int default_value);

struct key_t {
    std::uintptr_t hash;
    const char* str;
};

constexpr int k_max_listeners = 4;

struct event_slot {
    void** vtable;
    int debug_id;
    void (*handler)(void*);
};

event_slot g_slots[k_max_listeners]{};
int g_slot_count = 0;
void* g_listener_vtable[3]{};

struct shot_line {
    visuals::vec3 start{};
    visuals::vec3 end{};
    float time = 0.0f;
};

struct impact_t {
    visuals::vec3 position{};
    float time = 0.0f;
};

constexpr int k_max_buffered = 16;
constexpr int k_max_lines = 32;
constexpr int k_max_impacts = 64;

impact_t g_buffered[k_max_buffered]{};
int g_buffered_count = 0;
visuals::vec3 g_eye{};
float g_buffered_time = -1.0f;

shot_line g_lines[k_max_lines]{};
int g_line_count = 0;

impact_t g_impacts[k_max_impacts]{};
int g_impact_count = 0;

volatile long g_lock = 0;

struct guard {
    guard() {
        while (InterlockedCompareExchange(&g_lock, 1, 0) != 0) YieldProcessor();
    }
    ~guard() { InterlockedExchange(&g_lock, 0); }
};

get_controller_fn g_get_controller = nullptr;
get_float_fn g_get_float = nullptr;
get_int_fn g_get_int = nullptr;
fire_event_fn g_dispatch_original = nullptr;
bool g_attempted = false;
bool g_registered = false;
unsigned long g_seen_events = 0;

float game_time() {
    const std::uintptr_t globals = visuals::rd<std::uintptr_t>(
        pattern::module_base("client.dll") + off::client::globalvars);
    if (!globals) return 0.0f;

    return visuals::rd<float>(globals + 0x30);
}

bool local_eye(visuals::vec3& out) {
    const std::uintptr_t base = pattern::module_base("client.dll");
    const std::uintptr_t pawn = visuals::rd<std::uintptr_t>(base + off::client::playerpawn);
    if (!pawn || !visuals::rd<int>(pawn + off::entity::health)) return false;

    const std::uintptr_t scene = visuals::rd<std::uintptr_t>(pawn + off::entity::gamescenenode);
    if (!scene) return false;

    visuals::vec3 origin{};
    visuals::vec3 offset{};
    if (!visuals::safe_copy(&origin, scene + off::scene::origin, sizeof(origin))) return false;
    if (!visuals::safe_copy(&offset, pawn + off::entity::viewoffset, sizeof(offset))) return false;

    out = visuals::vec3{ origin.x + offset.x, origin.y + offset.y, origin.z + offset.z };
    return true;
}

float dot(const visuals::vec3& a, const visuals::vec3& b) {
    return a.x * b.x + a.y * b.y + a.z * b.z;
}

float length(const visuals::vec3& v) { return std::sqrt(dot(v, v)); }

void push_line(const visuals::vec3& start, const visuals::vec3& end, float time) {
    if (g_line_count >= k_max_lines) {
        std::memmove(&g_lines[0], &g_lines[1], sizeof(shot_line) * (k_max_lines - 1));
        --g_line_count;
    }
    g_lines[g_line_count++] = shot_line{ start, end, time };
}

void push_impact(const visuals::vec3& position, float time) {
    if (g_impact_count >= k_max_impacts) {
        std::memmove(&g_impacts[0], &g_impacts[1], sizeof(impact_t) * (k_max_impacts - 1));
        --g_impact_count;
    }
    g_impacts[g_impact_count++] = impact_t{ position, time };
}

void flush() {
    if (!g_buffered_count) return;

    const visuals::effects_settings& cfg = visuals::cfg().effects;
    const visuals::vec3 final_pos = g_buffered[g_buffered_count - 1].position;

    const visuals::vec3 ray{ final_pos.x - g_eye.x, final_pos.y - g_eye.y, final_pos.z - g_eye.z };
    const float ray_len = length(ray);
    if (ray_len < 0.1f) return;

    const visuals::vec3 dir{ ray.x / ray_len, ray.y / ray_len, ray.z / ray_len };

    for (int i = 0; i < g_buffered_count; ++i) {
        const visuals::vec3 to{ g_buffered[i].position.x - g_eye.x,
                                g_buffered[i].position.y - g_eye.y,
                                g_buffered[i].position.z - g_eye.z };
        const float proj = dot(to, dir);
        const float along = proj > 0.0f ? proj : 0.0f;
        const visuals::vec3 corrected{ g_eye.x + dir.x * along, g_eye.y + dir.y * along,
                                       g_eye.z + dir.z * along };

        if (cfg.impacts) push_impact(corrected, g_buffered_time);
    }

    if (cfg.tracers) push_line(g_eye, final_pos, g_buffered_time);
}

void on_bullet_impact(void* event_address) {
    const std::uintptr_t event = reinterpret_cast<std::uintptr_t>(event_address);
    if (!event) return;

    const key_t userid{ 0, "userid" };
    const std::uintptr_t controller = g_get_controller(event, &userid);

    const float x = g_get_float(event, "x", 0.0f);
    const float y = g_get_float(event, "y", 0.0f);
    const float z = g_get_float(event, "z", 0.0f);
    if (!std::isfinite(x) || !std::isfinite(y) || !std::isfinite(z)) return;

    const std::uintptr_t local = visuals::rd<std::uintptr_t>(
        pattern::module_base("client.dll") + off::client::playercontroller);
    const bool mine = local ? controller == local : controller != 0;

    if (g_seen_events < 3) {
        ++g_seen_events;
        log::write("tracer: bullet_impact local=%p shooter=%p mine=%d at %.1f %.1f %.1f",
                   reinterpret_cast<void*>(local), reinterpret_cast<void*>(controller), mine ? 1 : 0,
                   x, y, z);
    }
    if (!mine) return;

    const float time = game_time();

    guard lock;

    if (time != g_buffered_time) {
        flush();
        g_buffered_count = 0;
        g_buffered_time = time;

        visuals::vec3 eye{};
        if (local_eye(eye)) g_eye = eye;
    }

    if (g_buffered_count >= k_max_buffered) g_buffered_count = 0;
    g_buffered[g_buffered_count++] = impact_t{ visuals::vec3{ x, y, z }, time };
}

void player_hurt_handler(void* event) {

    if (event) {
        const std::uintptr_t attacker = event_controller(event, "attacker");
        const std::uintptr_t victim = event_controller(event, "userid");
        const std::uintptr_t local = visuals::rd<std::uintptr_t>(
            pattern::module_base("client.dll") + off::client::playercontroller);
        const int damage = event_int(event, "dmg_health", 0);
        if (attacker && victim && local && attacker == local && attacker != victim && damage > 0)
            sounds::play_hit();
    }

    hud::on_player_hurt(event);
}

void bullet_impact_handler(void* event) {
    if (visuals::cfg().effects.tracers || visuals::cfg().effects.impacts) on_bullet_impact(event);
}

void* __fastcall fire_game_event(void* self, void* event) {
    __try {
        auto* slot = reinterpret_cast<event_slot*>(self);
        if (slot >= &g_slots[0] && slot < &g_slots[k_max_listeners] && slot->handler)
            slot->handler(event);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        static bool once = false;
        if (!once) {
            once = true;
            log::write("tracer: fault inside event listener (contained)");
        }
    }
    return nullptr;
}

int __fastcall get_event_debug_id(void* self) {
    return reinterpret_cast<event_slot*>(self)->debug_id;
}

const char* event_name(std::uintptr_t event) {
    __try {
        void** table = *reinterpret_cast<void***>(event);
        using name_fn = const char*(__fastcall*)(void*);
        return reinterpret_cast<name_fn>(table[1])(reinterpret_cast<void*>(event));
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return nullptr;
    }
}

void* __fastcall dispatch_hook(void* self, void* event) {
    __try {
        if (event) {
            const char* name = event_name(reinterpret_cast<std::uintptr_t>(event));
            if (name && std::strcmp(name, "bullet_impact") == 0) bullet_impact_handler(event);
            else if (name && std::strcmp(name, "player_death") == 0) death_effect::on_event(event);
            else if (name && std::strcmp(name, "player_hurt") == 0) player_hurt_handler(event);
        }
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        static bool once = false;
        if (!once) {
            once = true;
            log::write("tracer: fault inside dispatch hook (contained)");
        }
    }
    return g_dispatch_original ? g_dispatch_original(self, event) : nullptr;
}

create_interface_fn create_interface(const char* module) {
    const HMODULE handle = GetModuleHandleA(module);
    if (!handle) return nullptr;
    return reinterpret_cast<create_interface_fn>(
        reinterpret_cast<void*>(GetProcAddress(handle, "CreateInterface")));
}

}

std::uintptr_t event_controller(void* event, const char* key) {
    if (!event || !g_get_controller) return 0;
    const key_t query{ 0, key };
    __try {
        return g_get_controller(reinterpret_cast<std::uintptr_t>(event), &query);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return 0;
    }
}

float event_float(void* event, const char* key, float default_value) {
    if (!event || !g_get_float) return default_value;
    __try {
        return g_get_float(reinterpret_cast<std::uintptr_t>(event), key, default_value);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return default_value;
    }
}

int event_int(void* event, const char* key, int default_value) {
    if (!event || !g_get_int) return default_value;
    __try {
        return g_get_int(reinterpret_cast<std::uintptr_t>(event), key, default_value);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return default_value;
    }
}

float current_time() { return game_time(); }

bool install() {
    if (g_registered || g_dispatch_original) return true;
    if (g_attempted) return false;
    g_attempted = true;

    g_get_controller = reinterpret_cast<get_controller_fn>(pattern::find(
        "client.dll", "client.dll:488D05*????????4D8BF8488901+80~"));
    g_get_float = reinterpret_cast<get_float_fn>(pattern::find(
        "client.dll", "client.dll:>E8????????0F28D8895C2420"));
    g_get_int = reinterpret_cast<get_int_fn>(pattern::find(
        "client.dll", "client.dll:>E8????????3D00800000"));
    log::write("tracer: event getters controller=%p float=%p int=%p",
               reinterpret_cast<void*>(g_get_controller), reinterpret_cast<void*>(g_get_float),
               reinterpret_cast<void*>(g_get_int));
    if (!g_get_controller || !g_get_float) {
        log::write("tracer: event getters missing (controller=%p float=%p)",
                   reinterpret_cast<void*>(g_get_controller), reinterpret_cast<void*>(g_get_float));
        return false;
    }

    const std::uintptr_t base = pattern::module_base("client.dll");

    const std::uintptr_t dispatch = pattern::find(
        "client.dll", "client.dll:40535641544883EC30488BF2");

    std::uintptr_t slot = 0;
    for (std::uintptr_t cursor = 0; cursor < base + 0x4000000;) {
        const std::uintptr_t candidate = pattern::find_from(
            cursor, "client.dll", "client.dll:488B0D*????????488B01FF50??FFC3");
        if (!candidate) break;
        cursor = candidate + 1;

        const std::uintptr_t object = visuals::rd<std::uintptr_t>(candidate);
        if (object) {
            const std::uintptr_t table = visuals::rd<std::uintptr_t>(object);
            const std::uintptr_t entry = table ? visuals::rd<std::uintptr_t>(table + 8 * 8) : 0;
            if (dispatch && entry != dispatch) continue;
            if (!entry) continue;
        }

        slot = candidate;
        if (object) break;
    }

    void* manager = nullptr;
    for (int i = 0; i < 120 && !manager; ++i) {
        if (slot) manager = visuals::rd<void*>(slot);
        if (manager) break;

        if (i == 20) {
            create_interface_fn create = create_interface("client.dll");
            if (!create) create = create_interface("engine2.dll");
            if (create) manager = create("GameEventSystemClientV001", nullptr);
            if (manager) break;
        }
        Sleep(250);
    }
    if (!manager) {
        log::write("tracer: no game event manager (slot=+0x%llx value=%p)",
                   (unsigned long long)(slot ? slot - base : 0),
                   slot ? visuals::rd<void*>(slot) : nullptr);
        return false;
    }

    void** table = reinterpret_cast<void**>(visuals::rd<std::uintptr_t>(
        reinterpret_cast<std::uintptr_t>(manager)));
    if (!table || !table[3]) {
        log::write("tracer: manager %p has no vtable", manager);
        return false;
    }

    if (dispatch && reinterpret_cast<std::uintptr_t>(table[8]) != dispatch) {
        log::write("tracer: manager %p does not dispatch through FireEventClientSide (%p)",
                   manager, reinterpret_cast<void*>(dispatch));
        return false;
    }

    log::write("tracer: manager=%p slot=+0x%llx add_listener=+0x%llx dispatch=+0x%llx",
               manager, (unsigned long long)(slot ? slot - base : 0),
               (unsigned long long)(reinterpret_cast<std::uintptr_t>(table[3]) - base),
               (unsigned long long)(reinterpret_cast<std::uintptr_t>(table[8]) - base));

    auto add = reinterpret_cast<add_listener_fn>(table[3]);

    g_listener_vtable[0] = nullptr;
    g_listener_vtable[1] = reinterpret_cast<void*>(&fire_game_event);
    g_listener_vtable[2] = reinterpret_cast<void*>(&get_event_debug_id);

    const auto register_event = [&](const char* name, void (*handler)(void*)) {
        if (g_slot_count >= k_max_listeners) return false;

        event_slot& entry = g_slots[g_slot_count];
        entry.vtable = g_listener_vtable;
        entry.debug_id = g_slot_count + 1;
        entry.handler = handler;

        if (!add(manager, &entry, name, false)) return false;
        ++g_slot_count;
        return true;
    };

    const bool bullet_ok = register_event("bullet_impact", &bullet_impact_handler);
    const bool death_ok = register_event("player_death", &death_effect::on_event);
    const bool hurt_ok = register_event("player_hurt", &player_hurt_handler);
    g_registered = bullet_ok || death_ok || hurt_ok;

    log::write("tracer: listeners bullet_impact=%d player_death=%d player_hurt=%d",
               bullet_ok ? 1 : 0, death_ok ? 1 : 0, hurt_ok ? 1 : 0);

    if (g_registered) return true;

    log::write("tracer: AddListener refused, hooking FireEventClientSide");
    if (!table[8]) return false;

    void* original = nullptr;
    if (!detour::install(table[8], reinterpret_cast<void*>(&dispatch_hook), &original)) {
        log::write("tracer: detour refused at %p", table[8]);
        return false;
    }
    g_dispatch_original = reinterpret_cast<fire_event_fn>(original);
    log::write("tracer: manager=%p dispatch hooked at %p", manager, table[8]);
    return true;
}

namespace {

ImU32 scaled(ImU32 color, float factor) {
    if (factor < 0.0f) factor = 0.0f;
    if (factor > 1.0f) factor = 1.0f;
    const auto alpha = static_cast<ImU32>(static_cast<float>((color >> 24) & 0xFF) * factor);
    return (color & 0x00FFFFFFu) | (alpha << 24);
}

void draw_tracers(ImDrawList* dl, const visuals::scene_state& st,
                  const visuals::effects_settings& cfg, float time) {
    const float duration = cfg.tracer_duration > 0.05f ? cfg.tracer_duration : 0.05f;

    int write = 0;
    for (int i = 0; i < g_line_count; ++i) {
        const float elapsed = time - g_lines[i].time;
        if (elapsed < 0.0f || elapsed > duration) continue;
        g_lines[write++] = g_lines[i];

        const float fade = 1.0f - elapsed / duration;
        const ImU32 color = scaled(cfg.tracer_color, fade);

        ImVec2 from{};
        if (!visuals::world_to_screen(st.view, g_lines[i].start, from)) {
            const ImVec2 size = ImGui::GetIO().DisplaySize;
            from = ImVec2(size.x * 0.5f, size.y * 0.5f);
        }

        ImVec2 to{};
        if (!visuals::world_to_screen(st.view, g_lines[i].end, to)) continue;

        dl->AddLine(from, to, color, 1.5f);
    }
    g_line_count = write;
}

void draw_impacts(ImDrawList* dl, const visuals::scene_state& st,
                  const visuals::effects_settings& cfg, float time) {
    const float duration = cfg.impact_duration > 0.05f ? cfg.impact_duration : 0.05f;
    constexpr float half_size = 1.75f;

    static constexpr int faces[6][4]{
        { 0, 3, 2, 1 }, { 4, 5, 6, 7 }, { 0, 1, 5, 4 },
        { 2, 3, 7, 6 }, { 0, 4, 7, 3 }, { 1, 2, 6, 5 },
    };
    static constexpr int edges[12][2]{
        { 0, 1 }, { 1, 2 }, { 2, 3 }, { 3, 0 }, { 4, 5 }, { 5, 6 },
        { 6, 7 }, { 7, 4 }, { 0, 4 }, { 1, 5 }, { 2, 6 }, { 3, 7 },
    };

    int write = 0;
    for (int i = 0; i < g_impact_count; ++i) {
        const float elapsed = time - g_impacts[i].time;
        if (elapsed < 0.0f || elapsed > duration) continue;
        g_impacts[write++] = g_impacts[i];

        const float progress = elapsed / duration;
        const float fade = 1.0f - progress * progress;
        if (fade <= 0.0f) continue;

        ImVec2 pts[8]{};
        bool visible = true;
        for (int c = 0; c < 8 && visible; ++c) {
            const visuals::vec3 corner{
                g_impacts[i].position.x + ((c & 1) ? half_size : -half_size),
                g_impacts[i].position.y + ((c & 2) ? half_size : -half_size),
                g_impacts[i].position.z + ((c & 4) ? half_size : -half_size),
            };
            visible = visuals::world_to_screen(st.view, corner, pts[c]);
        }
        if (!visible) continue;

        const ImU32 edge = scaled(cfg.impact_color, fade);
        const ImU32 fill = scaled(cfg.impact_color, fade * 0.25f);

        for (const auto& f : faces) {
            const ImVec2 quad[4]{ pts[f[0]], pts[f[1]], pts[f[2]], pts[f[3]] };
            dl->AddConvexPolyFilled(quad, 4, fill);
        }
        for (const auto& e : edges) dl->AddLine(pts[e[0]], pts[e[1]], edge, 1.0f);
    }
    g_impact_count = write;
}

}

void render() {
    const visuals::effects_settings& cfg = visuals::cfg().effects;
    if (!cfg.tracers && !cfg.impacts) return;

    const visuals::scene_state& st = visuals::state();
    if (!st.count || !st.local) return;

    const float time = game_time();

    guard lock;

    if (g_buffered_count && time != g_buffered_time) {
        flush();
        g_buffered_count = 0;
        g_buffered_time = -1.0f;
    }

    ImDrawList* dl = ImGui::GetForegroundDrawList();
    if (cfg.tracers) draw_tracers(dl, st, cfg, time);
    if (cfg.impacts) draw_impacts(dl, st, cfg, time);
}

}
