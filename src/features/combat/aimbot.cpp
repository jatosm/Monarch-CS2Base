#include "features/combat/combat.h"

#include "sdk/offsets.h"

#include <cmath>
#include <windows.h>

namespace vsp::combat {

namespace {

constexpr float k_deg = 57.29577951308232f;

visuals::vec3 angle_to(const visuals::vec3& from, const visuals::vec3& to) {
    const float dx = to.x - from.x;
    const float dy = to.y - from.y;
    const float dz = to.z - from.z;
    const float flat = std::sqrt(dx * dx + dy * dy);

    visuals::vec3 out{};
    out.x = -std::atan2(dz, flat) * k_deg;
    out.y = std::atan2(dy, dx) * k_deg;
    return out;
}

float norm_yaw(float yaw) {
    while (yaw > 180.0f) yaw -= 360.0f;
    while (yaw < -180.0f) yaw += 360.0f;
    return yaw;
}

float delta(const visuals::vec3& a, const visuals::vec3& b) {
    const float dp = a.x - b.x;
    const float dy = norm_yaw(a.y - b.y);
    return std::sqrt(dp * dp + dy * dy);
}

visuals::vec3 forward_from(float pitch, float yaw) {
    const float sp = std::sin(pitch / k_deg), cp = std::cos(pitch / k_deg);
    const float sy = std::sin(yaw / k_deg), cy = std::cos(yaw / k_deg);
    return visuals::vec3{ cp * cy, cp * sy, -sp };
}

visuals::vec3 eye_of(const visuals::scene_state& st) {
    visuals::vec3 eye{};
    const std::uintptr_t scene =
        visuals::rd<std::uintptr_t>(st.local + off::entity::gamescenenode);
    if (scene) eye = visuals::rd<visuals::vec3>(scene + off::scene::origin);

    const visuals::vec3 view =
        visuals::rd<visuals::vec3>(st.local + off::entity::viewoffset);
    eye.x += view.x;
    eye.y += view.y;
    eye.z += view.z;
    return eye;
}

}

void draw_fov_circle() {
    aim_settings& a = cfg().aim;
    if (!a.enabled || !a.fov_circle) return;

    const visuals::scene_state& st = visuals::state();
    if (!st.local || !st.client) return;

    const visuals::vec3 angles = visuals::rd<visuals::vec3>(st.client + off::client::viewangles);
    const visuals::vec3 eye = eye_of(st);
    const visuals::vec3 fwd = forward_from(angles.x + static_cast<float>(a.fov), angles.y);
    const visuals::vec3 probe{eye.x + fwd.x * 512.0f, eye.y + fwd.y * 512.0f, eye.z + fwd.z * 512.0f};

    ImVec2 screen{};
    if (!visuals::world_to_screen(st.view, probe, screen)) return;

    const ImGuiIO& io = ImGui::GetIO();
    const ImVec2 center(io.DisplaySize.x * 0.5f, io.DisplaySize.y * 0.5f);
    const float dx = screen.x - center.x;
    const float dy = screen.y - center.y;
    const float radius = std::sqrt(dx * dx + dy * dy);

    if (radius < 2.0f || radius > io.DisplaySize.x * 8.0f) return;

    ImDrawList* dl = ImGui::GetBackgroundDrawList();
    dl->AddCircle(center, radius, IM_COL32(0, 0, 0, 90), 128, 3.0f);
    dl->AddCircle(center, radius, IM_COL32(255, 139, 179, 130), 128, 1.2f);
}

void aimbot_tick(bool menuopen) {
    aim_settings& a = cfg().aim;
    static std::uintptr_t held = 0;
    static DWORD since = 0;
    static bool toggled = false;
    static bool previous = false;

    if (!a.enabled || menuopen) {
        held = 0;
        return;
    }
    if (!activated(a.key, a.mode, toggled, previous)) {
        held = 0;
        return;
    }

    const visuals::scene_state& st = visuals::state();
    if (!st.local || !st.client || st.count == 0) {
        held = 0;
        return;
    }
    if (visuals::rd<int>(st.local + off::entity::health) <= 0) {
        held = 0;
        return;
    }

    const visuals::vec3 eye = eye_of(st);
    const visuals::vec3 current = visuals::rd<visuals::vec3>(st.client + off::client::viewangles);

    std::uintptr_t best_pawn = 0;
    visuals::vec3 best_angle{};
    float best_delta = 1e9f;

    for (int i = 0; i < st.count; ++i) {
        const visuals::player& p = st.players[i];
        if (cfg().teamcheck && p.team == st.localteam) continue;
        if (!p.hasbones) continue;
        if (cfg().vischeck && !visible(p)) continue;

        for (unsigned bit = part_head; bit <= part_legs; bit <<= 1) {
            if (!(a.parts & bit)) continue;
            const int id = bone_id_for_part(bit);
            if (id < 0) continue;

            const visuals::vec3& point = p.bone[id];
            if (point.x == 0.0f && point.y == 0.0f && point.z == 0.0f) continue;

            const visuals::vec3 want = angle_to(eye, point);
            const float d = delta(want, current);
            if (d < best_delta) {
                best_delta = d;
                best_pawn = p.pawn;
                best_angle = want;
            }
        }
    }

    if (!best_pawn || (a.usefov && best_delta > static_cast<float>(a.fov))) {
        held = 0;
        return;
    }

    const DWORD now = GetTickCount();
    if (best_pawn != held) {
        held = best_pawn;
        since = now;
    }
    if (a.usedelay && now - since < static_cast<DWORD>(a.delay)) return;

    const float step = a.smooth > 1 ? static_cast<float>(a.smooth) : 1.0f;
    visuals::vec3 out = current;
    out.x += (best_angle.x - current.x) / step;
    out.y += norm_yaw(best_angle.y - current.y) / step;
    out.z = 0.0f;

    if (out.x > 89.0f) out.x = 89.0f;
    if (out.x < -89.0f) out.x = -89.0f;
    out.y = norm_yaw(out.y);

    visuals::write_bytes(st.client + off::client::viewangles, &out, sizeof(out));
}

}
