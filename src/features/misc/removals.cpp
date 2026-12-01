#include "features/misc/removals.h"

#include "core/addresses.h"
#include "core/cvar.h"
#include "core/detour.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"

#include <cstring>

namespace vsp::misc {

namespace {

using prepare_fn = float(__fastcall*)(std::uintptr_t, void*, float);

prepare_fn g_original = nullptr;
bool g_installed = false;
bool g_attempted = false;

using legs_fn = std::uintptr_t(__fastcall*)(std::uintptr_t, std::uintptr_t, std::uintptr_t,
                                            std::uintptr_t, std::uintptr_t);
legs_fn g_legs_original = nullptr;
bool g_legs_attempted = false;

using scope_fn = void(__fastcall*)(std::uintptr_t, std::uintptr_t);
scope_fn g_scope_original = nullptr;
bool g_scope_attempted = false;

using crosshair_fn = bool(__fastcall*)(std::uintptr_t);
crosshair_fn g_crosshair_original = nullptr;
bool g_crosshair_attempted = false;

bool contains_ci(const char* haystack, const char* needle) {
    if (!haystack || !needle) return false;
    const std::size_t len = std::strlen(needle);
    for (const char* p = haystack; *p; ++p) {
        std::size_t i = 0;
        while (i < len && p[i] &&
               (p[i] == needle[i] ||
                (p[i] >= 'A' && p[i] <= 'Z' ? p[i] - 'A' : p[i] - 'a') ==
                    (needle[i] >= 'A' && needle[i] <= 'Z' ? needle[i] - 'A' : needle[i] - 'a'))) {
            ++i;
        }
        if (i == len) return true;
    }
    return false;
}

void strip_smoke(std::uintptr_t system) {
    for (int index = 64; index < 4096; ++index) {
        const std::uintptr_t ent = visuals::entity_at(system, index);
        if (!ent) continue;

        const std::uintptr_t identity = visuals::rd<std::uintptr_t>(ent + 0x10);
        if (!identity) continue;
        const std::uintptr_t name_ptr = visuals::rd<std::uintptr_t>(identity + 0x20);
        if (!name_ptr) continue;

        char name[64]{};
        if (!visuals::safe_copy(name, name_ptr, sizeof(name) - 1)) continue;
        if (!contains_ci(name, "smokegrenade")) continue;

        static bool logged = false;
        if (!logged) {
            logged = true;
            log::write("removals: smoke entity found (%s) at index %d", name, index);
        }

        const std::int32_t zero_tick = 0;
        const unsigned char zero = 0;
        visuals::write_bytes(ent + off::smoke::tickbegin, &zero_tick, sizeof(zero_tick));
        visuals::write_bytes(ent + off::smoke::didsmoke, &zero, 1);
        visuals::write_bytes(ent + off::smoke::spawned, &zero, 1);
    }
}

constexpr std::uintptr_t k_param_count = 0x18;
constexpr std::uintptr_t k_param_array = 0x20;
constexpr std::uintptr_t k_param_stride = 0x40;
constexpr std::uintptr_t k_param_name = 0x28;

void strip_fog(std::uintptr_t material) {
    const std::uintptr_t parameters = visuals::rd<std::uintptr_t>(material + k_param_array);
    if (!parameters) return;

    const std::uint32_t count = visuals::rd<std::uint32_t>(material + k_param_count);
    if (!count || count > 512) return;

    for (std::uint32_t i = 0; i < count; ++i) {
        const std::uintptr_t parameter = parameters + i * k_param_stride;
        const char* name = visuals::rd<const char*>(parameter + k_param_name);
        if (!name) continue;

        const bool fog = std::strcmp(name, "g_flBrightnessExposureBias") == 0 ||
                         std::strcmp(name, "g_flRenderOnlyExposureBias") == 0;
        if (fog) {
            const float bias = -6.0f;
            visuals::write_bytes(parameter, &bias, sizeof(bias));
            continue;
        }

    }
}

float __fastcall hook(std::uintptr_t material, void* a2, float a3) {
    if (material && visuals::cfg().world.remove_fog) {
        strip_fog(material);
    }
    return g_original ? g_original(material, a2, a3) : 0.0f;
}

std::uintptr_t __fastcall legs_hook(std::uintptr_t a1, std::uintptr_t a2, std::uintptr_t a3,
                                    std::uintptr_t a4, std::uintptr_t a5) {
    if (visuals::cfg().world.remove_legs) return 0;
    return g_legs_original ? g_legs_original(a1, a2, a3, a4, a5) : 0;
}

void __fastcall scope_hook(std::uintptr_t a1, std::uintptr_t a2) {
    if (g_scope_original) g_scope_original(a1, a2);
    if (a2 && visuals::cfg().world.remove_scope) {
        const unsigned char zero = 0;
        visuals::write_bytes(a2 + 4, &zero, 1);
    }
}

bool __fastcall crosshair_hook(std::uintptr_t a1) {
    if (visuals::cfg().world.remove_crosshair) return false;
    return g_crosshair_original ? g_crosshair_original(a1) : false;
}

}

void tick_removals() {
    const visuals::scene_state& st = visuals::state();
    const visuals::world_settings& world = visuals::cfg().world;

    if (st.local) {
        if (world.remove_flash) {
            const float zero = 0.0f;
            visuals::write_bytes(st.local + off::pawn::flashduration, &zero, sizeof(zero));
        }
    }

    if (world.remove_3d_skybox) cvar::set_float("r_draw3dskybox", 0.0f);

    {
        static bool logged = false;
        const bool off = world.remove_bullet_holes || world.remove_blood;
        const bool ok = cvar::set_float("r_drawdecals", off ? 0.0f : 1.0f);

        cvar::set_float("r_csgo_render_decals", off ? 0.0f : 1.0f);
        const bool ok_model = cvar::set_float("r_drawmodeldecals", world.remove_blood ? 0.0f : 1.0f);
        if (!logged && (world.remove_bullet_holes || world.remove_blood)) {
            logged = true;
            log::write("removals: r_drawdecals=%d r_drawmodeldecals=%d", ok ? 1 : 0, ok_model ? 1 : 0);
        }
    }

    if (world.remove_smoke && st.system) strip_smoke(st.system);
}

bool install_removals() {
    if (g_installed) return true;
    if (g_attempted) return false;
    if (!pattern::module_base("materialsystem2.dll")) return false;
    g_attempted = true;

    const std::uintptr_t target = pattern::find("materialsystem2.dll", addr::preparematerial);
    if (!target) {
        log::write("removals: PrepareSceneMaterial signature not found");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&hook),
                         &original)) {
        log::write("removals: PrepareSceneMaterial detour refused");
        return false;
    }

    g_original = reinterpret_cast<prepare_fn>(original);
    g_installed = true;
    log::write("removals: PrepareSceneMaterial hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

bool install_legs_removal() {
    if (g_legs_original) return true;
    if (g_legs_attempted) return false;
    if (!pattern::module_base("client.dll")) return false;
    g_legs_attempted = true;

    const std::uintptr_t target = pattern::find("client.dll", addr::drawlegs);
    if (!target) {
        log::write("removals: draw_legs signature not found");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&legs_hook),
                         &original)) {
        log::write("removals: draw_legs detour refused");
        return false;
    }

    g_legs_original = reinterpret_cast<legs_fn>(original);
    log::write("removals: draw_legs hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

bool install_scope_removal() {
    if (g_scope_original) return true;
    if (g_scope_attempted) return false;
    if (!pattern::module_base("client.dll")) return false;
    g_scope_attempted = true;

    const std::uintptr_t target = pattern::find("client.dll", addr::renderscope);
    if (!target) {
        log::write("removals: render_scope signature not found");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&scope_hook),
                         &original)) {
        log::write("removals: render_scope detour refused");
        return false;
    }

    g_scope_original = reinterpret_cast<scope_fn>(original);
    log::write("removals: render_scope hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

bool install_crosshair_removal() {
    if (g_crosshair_original) return true;
    if (g_crosshair_attempted) return false;
    if (!pattern::module_base("client.dll")) return false;
    g_crosshair_attempted = true;

    const std::uintptr_t target = pattern::find("client.dll", addr::rendercrosshair);
    if (!target) {
        log::write("removals: render_crosshair signature not found");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&crosshair_hook),
                         &original)) {
        log::write("removals: render_crosshair detour refused");
        return false;
    }

    g_crosshair_original = reinterpret_cast<crosshair_fn>(original);
    log::write("removals: render_crosshair hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

}
