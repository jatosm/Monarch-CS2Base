#include "features/misc/camera.h"

#include "features/combat/combat.h"
#include "features/misc/viewmodel.h"

#include "core/addresses.h"
#include "core/detour.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"
#include "sdk/schema.h"

#include <cmath>

namespace vsp::misc {

namespace {

using override_fn = void(__fastcall*)(void*, void*);

override_fn g_override = nullptr;
bool g_installed = false;
bool g_attempted = false;

struct fwd_vec {
    float x, y, z;
};

fwd_vec angles_to_forward(float pitch, float yaw) {
    const float sp = std::sin(pitch * 3.14159265f / 180.0f);
    const float cp = std::cos(pitch * 3.14159265f / 180.0f);
    const float sy = std::sin(yaw * 3.14159265f / 180.0f);
    const float cy = std::cos(yaw * 3.14159265f / 180.0f);
    return fwd_vec{cp * cy, cp * sy, -sp};
}

void apply(void* setup) {
    if (!setup) return;

    visuals::settings& s = visuals::cfg();
    const auto& cam = s.camera;

    const auto setup_base = reinterpret_cast<std::uintptr_t>(setup);
    if (!cam.change_aspect) {

        const std::uint8_t flags = visuals::rd<std::uint8_t>(setup_base + sch::viewsetup::flags);
        if (flags & sch::viewsetup::explicit_aspect) {
            const std::uint8_t cleared =
                static_cast<std::uint8_t>(flags & ~sch::viewsetup::explicit_aspect);
            visuals::write_bytes(setup_base + sch::viewsetup::flags, &cleared, sizeof(cleared));
        }
    }

    if (vsp::viewmodel::settings& viewmodel = vsp::viewmodel::cfg(); viewmodel.enabled) {
        const float viewmodel_fov = viewmodel.fov;
        visuals::write_bytes(setup_base + sch::viewsetup::fovviewmodel, &viewmodel_fov,
                             sizeof(viewmodel_fov));
    }

    if (!cam.thirdperson && !cam.change_fov && !cam.change_aspect && !cam.remove_recoil) return;

    const std::uintptr_t client = pattern::module_base("client.dll");
    if (!client) return;

    const std::uintptr_t pawn = visuals::rd<std::uintptr_t>(client + off::client::playerpawn);
    if (!pawn) return;

    const int health = visuals::rd<int>(pawn + off::entity::health);
    if (health <= 0 || health > 100) return;

    const auto base = reinterpret_cast<std::uintptr_t>(setup);
    const visuals::vec3 angles = visuals::rd<visuals::vec3>(client + off::client::viewangles);

    if (cam.remove_recoil) {
        visuals::write_bytes(base + sch::viewsetup::angles, &angles, sizeof(angles));
    }

    if (cam.change_fov) {
        const bool scoped = visuals::rd<bool>(pawn + sch::pawn::isscoped);
        const float fov = scoped ? cam.fov : cam.fov;
        visuals::write_bytes(base + sch::viewsetup::fov, &fov, sizeof(fov));
    }

    if (cam.change_aspect) {
        const float fov = visuals::rd<float>(base + sch::viewsetup::fov);
        const float half = fov * 3.14159265f / 360.0f;
        const float scaled =
            std::atan(std::tan(half) * cam.aspect_ratio * 0.75f) * 360.0f / 3.14159265f;
        const std::uint8_t flags = visuals::rd<std::uint8_t>(base + sch::viewsetup::flags);

        visuals::write_bytes(base + sch::viewsetup::fov, &scaled, sizeof(scaled));
        visuals::write_bytes(base + sch::viewsetup::aspect, &cam.aspect_ratio,
                             sizeof(cam.aspect_ratio));
        const std::uint8_t next = static_cast<std::uint8_t>(flags | sch::viewsetup::explicit_aspect);
        visuals::write_bytes(base + sch::viewsetup::flags, &next, sizeof(next));
    }

    static bool tp_toggled = false;
    static bool tp_previous = false;
    const bool tp_key = combat::activated(cam.key, cam.mode, tp_toggled, tp_previous);

    if (cam.thirdperson && tp_key) {
        const std::uintptr_t scene = visuals::rd<std::uintptr_t>(pawn + off::entity::gamescenenode);
        if (!scene) return;

        const visuals::vec3 origin = visuals::rd<visuals::vec3>(scene + off::scene::origin);
        const visuals::vec3 viewoff = visuals::rd<visuals::vec3>(pawn + off::entity::viewoffset);
        const fwd_vec forward = angles_to_forward(angles.x, angles.y);

        const visuals::vec3 camera{
            origin.x + viewoff.x - forward.x * cam.distance,
            origin.y + viewoff.y - forward.y * cam.distance,
            origin.z + viewoff.z - forward.z * cam.distance,
        };

        visuals::write_bytes(base + sch::viewsetup::origin, &camera, sizeof(camera));
    }
}

void guarded_apply(void* setup) {
    __try {
        apply(setup);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        static bool once = false;
        if (!once) {
            once = true;
            log::write("camera: fault inside OverrideView hook (contained)");
        }
    }
}

void guarded_original(void* self, void* setup) {
    __try {
        g_override(self, setup);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        static bool once = false;
        if (!once) {
            once = true;
            log::write("camera: fault in the OverrideView trampoline (contained)");
        }
    }
}

void __fastcall hook(void* self, void* setup) {
    if (g_override) guarded_original(self, setup);
    guarded_apply(setup);
}

}

bool install_camera() {
    if (g_installed) return true;
    if (g_attempted) return false;

    if (!pattern::module_base("client.dll")) return false;
    g_attempted = true;

    const std::uintptr_t target = pattern::find("client.dll", addr::overrideview);
    if (!target) {
        log::write("camera: OverrideView signature not found, camera features off");
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target), reinterpret_cast<void*>(&hook),
                         &original)) {
        log::write("camera: OverrideView detour refused");
        return false;
    }

    g_override = reinterpret_cast<override_fn>(original);
    g_installed = true;
    log::write("camera: OverrideView hooked at %p", reinterpret_cast<void*>(target));
    return true;
}

}
