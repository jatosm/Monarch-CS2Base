#include "features/combat/combat.h"

#include "sdk/offsets.h"
#include <cmath>
#include <windows.h>

namespace vsp::combat {

namespace {

constexpr float k_crosshair_radius = 12.0f;

}

void triggerbot_tick(bool menuopen) {
    trigger_settings& t = cfg().trigger;
    static std::uintptr_t held = 0;
    static DWORD since = 0;
    static bool firing = false;
    static bool toggled = false;
    static bool previous = false;

    const auto release = [&]() {
        if (firing) {
            set_attack(visuals::state().client, false);
            firing = false;
        }
    };

    if (!t.enabled || menuopen) {
        release();
        held = 0;
        return;
    }
    if (!activated(t.key, t.mode, toggled, previous)) {
        release();
        held = 0;
        return;
    }

    const visuals::scene_state& st = visuals::state();
    if (!st.local || !st.client) {
        release();
        held = 0;
        return;
    }
    if (visuals::rd<int>(st.local + off::entity::health) <= 0) {
        release();
        held = 0;
        return;
    }

    const ImVec2 center(ImGui::GetIO().DisplaySize.x * 0.5f,
                        ImGui::GetIO().DisplaySize.y * 0.5f);
    const unsigned bit = 1u << (t.part < 0 ? 0 : (t.part > 5 ? 5 : t.part));
    const int id = bone_id_for_part(bit);

    std::uintptr_t best = 0;
    float best_distance = k_crosshair_radius;

    if (id >= 0) {
        for (int i = 0; i < st.count; ++i) {
            const visuals::player& p = st.players[i];
            if (cfg().teamcheck && p.team == st.localteam) continue;
            if (!p.hasbones) continue;
            if (cfg().vischeck && !visible(p)) continue;

            const visuals::vec3& point = p.bone[id];
            if (point.x == 0.0f && point.y == 0.0f && point.z == 0.0f) continue;

            ImVec2 screen{};
            if (!visuals::world_to_screen(st.view, point, screen)) continue;

            const float dx = screen.x - center.x;
            const float dy = screen.y - center.y;
            const float distance = dx * dx + dy * dy;
            if (distance < best_distance * best_distance) {
                best_distance = std::sqrt(distance);
                best = p.pawn;
            }
        }
    }

    if (!best) {
        release();
        held = 0;
        return;
    }

    const DWORD now = GetTickCount();
    if (best != held) {
        held = best;
        since = now;
    }
    if (t.usedelay && now - since < static_cast<DWORD>(t.delay)) {
        release();
        return;
    }

    set_attack(st.client, true);
    firing = true;
}

}
