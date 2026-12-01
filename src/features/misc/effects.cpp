#include "features/misc/effects.h"

#include "features/misc/sounds.h"

#include "features/visuals/visuals.h"
#include "sdk/offsets.h"
#include "sdk/schema.h"

#include <windows.h>

#include <cmath>

namespace vsp::effects {

namespace {

constexpr std::size_t k_max_events = 32;

struct hit_event {
    visuals::vec3 position{};
    float time = 0.0f;
    int damage = 0;
};

struct tracked {
    std::uintptr_t pawn = 0;
    int health = 0;
};

tracked g_tracked[64]{};
int g_tracked_count = 0;

hit_event g_events[k_max_events]{};
int g_event_count = 0;

std::uintptr_t g_last_weapon = 0;
int g_last_clip = -1;
float g_last_shot = -100.0f;

float now_seconds() {
    return static_cast<float>(GetTickCount64()) * 0.001f;
}

const visuals::player* find_local(const visuals::scene_state& st) {
    for (int i = 0; i < st.count; ++i) {
        if (st.players[i].pawn && st.players[i].pawn == st.local) return &st.players[i];
    }
    return nullptr;
}

constexpr int k_trail_points = 96;

struct trail_point {
    visuals::vec3 position{};
    float time = 0.0f;
};

trail_point g_trail[k_trail_points]{};
int g_trail_count = 0;

const visuals::trail_settings& trail_cfg() {
    return visuals::cfg().trail;
}

float trail_life() {
    const float life = trail_cfg().duration;
    return life > 0.2f ? life : 2.0f;
}

void update_trail(const visuals::scene_state& st) {
    if (!trail_cfg().enabled || !st.local) {
        g_trail_count = 0;
        return;
    }

    const std::uintptr_t node = visuals::rd<std::uintptr_t>(st.local + off::entity::gamescenenode);
    if (!node) return;

    const visuals::vec3 position = visuals::rd<visuals::vec3>(node + off::scene::origin);
    if (position.x == 0.0f && position.y == 0.0f && position.z == 0.0f) return;

    const float now = now_seconds();

    if (g_trail_count > 0) {
        const trail_point& last = g_trail[g_trail_count - 1];
        const float dx = position.x - last.position.x;
        const float dy = position.y - last.position.y;
        const float dz = position.z - last.position.z;
        if (now - last.time < 0.025f && dx * dx + dy * dy + dz * dz < 0.25f) return;
    }

    if (g_trail_count == k_trail_points) {
        for (int i = 1; i < k_trail_points; ++i) g_trail[i - 1] = g_trail[i];
        --g_trail_count;
    }

    trail_point& slot = g_trail[g_trail_count++];
    slot.position = position;
    slot.time = now;
}

tracked* entry_for(std::uintptr_t pawn) {
    for (int i = 0; i < g_tracked_count; ++i) {
        if (g_tracked[i].pawn == pawn) return &g_tracked[i];
    }
    if (g_tracked_count < 64) {
        tracked& slot = g_tracked[g_tracked_count++];
        slot.pawn = pawn;
        slot.health = 0;
        return &slot;
    }
    return nullptr;
}

void push_event(const visuals::vec3& position, int damage) {
    if (g_event_count >= k_max_events) {
        for (int i = 1; i < k_max_events; ++i) g_events[i - 1] = g_events[i];
        --g_event_count;
    }
    g_events[g_event_count++] = hit_event{ position, now_seconds(), damage };
}

}

void tick() {
    const visuals::scene_state& st = visuals::state();
    update_trail(st);
    if (!st.count || !st.local) return;

    visuals::settings& s = visuals::cfg();

    const visuals::player* local = find_local(st);
    if (local && local->health > 0) {
        const std::uintptr_t weapon = visuals::active_weapon(*local);
        if (weapon) {
            if (weapon != g_last_weapon) {
                g_last_weapon = weapon;
                g_last_clip = -1;
            }

            const int shots = visuals::rd<int>(st.local + off::pawn::shotsfired);
            if (g_last_clip >= 0 && shots > g_last_clip) g_last_shot = now_seconds();
            g_last_clip = shots;
        }
    }

    const float now = now_seconds();

    for (int i = 0; i < st.count; ++i) {
        const visuals::player& p = st.players[i];
        if (!p.pawn || p.pawn == st.local) continue;
        if (s.teamcheck && p.team == st.localteam) continue;

        tracked* known = entry_for(p.pawn);
        if (!known) continue;

        if (known->health > 0 && p.health > 0 && p.health < known->health) {
            const int damage = known->health - p.health;
            if (now - g_last_shot < 0.35f) {
                visuals::vec3 at = p.origin;
                if (p.hasbones) {
                    at = p.bone[visuals::bone_spine2];
                    if (!at.x && !at.y && !at.z) at = p.origin;
                }
                push_event(at, damage);
            }
        }
        known->health = p.health;
    }
}

namespace {

void draw_hat(const visuals::scene_state& st) {
    const visuals::hat_settings& hat = visuals::cfg().hat;
    if (!hat.enabled || !st.local) return;

    visuals::vec3 head{};
    const visuals::player* local = find_local(st);
    if (local && local->hasbones) {
        head = local->bone[visuals::bone_head];
    } else {
        const std::uintptr_t scene = visuals::rd<std::uintptr_t>(st.local + off::entity::gamescenenode);
        const std::uintptr_t bones = scene ? visuals::rd<std::uintptr_t>(scene + off::scene::bones) : 0;
        if (bones) head = visuals::rd<visuals::vec3>(bones + 0x20 * visuals::bone_head);
    }
    if (head.x == 0.0f && head.y == 0.0f && head.z == 0.0f) return;

    constexpr int k_segments = 20;
    constexpr float k_brim_radius = 7.4f;
    constexpr float k_height = 5.2f;
    constexpr float k_brim_lift = 3.9f;

    ImDrawList* dl = ImGui::GetForegroundDrawList();

    const auto ring_point = [&](float radius, float height, int index) {
        const float angle = 6.2831853f * static_cast<float>(index) / static_cast<float>(k_segments);
        visuals::vec3 world = head;
        world.x += std::cosf(angle) * radius;
        world.y += std::sinf(angle) * radius;
        world.z += height;
        return world;
    };

    const float radii[2] = { k_brim_radius, k_brim_radius * 0.46f };
    const float heights[2] = { k_brim_lift, k_brim_lift + k_height * 0.52f };
    const ImU32 ring_colors[2] = { hat.secondary, hat.color };
    for (int ring = 0; ring < 2; ++ring) {
        ImVec2 points[k_segments];
        int valid = 0;
        for (int i = 0; i < k_segments; ++i) {
            ImVec2 screen{};
            if (visuals::world_to_screen(st.view, ring_point(radii[ring], heights[ring], i), screen))
                points[valid++] = screen;
        }
        if (valid >= 3) dl->AddPolyline(points, valid, ring_colors[ring], ImDrawFlags_Closed, 1.4f);
    }

    ImVec2 apex_screen{};
    if (!visuals::world_to_screen(st.view, ring_point(0.0f, k_brim_lift + k_height, 0), apex_screen)) return;
    for (int i = 0; i < k_segments; i += 2) {
        ImVec2 brim_screen{};
        if (!visuals::world_to_screen(st.view, ring_point(k_brim_radius, k_brim_lift, i), brim_screen)) continue;
        dl->AddLine(apex_screen, brim_screen, hat.color, 1.4f);
    }
}

void draw_trail(const visuals::scene_state& st) {
    const visuals::trail_settings& cfg = trail_cfg();
    if (!cfg.enabled || g_trail_count < 2) return;

    ImDrawList* dl = ImGui::GetForegroundDrawList();
    const float now = now_seconds();
    const float life = trail_life();
    constexpr float k_lift = 3.0f;

    bool have_previous = false;
    ImVec2 previous{};
    for (int i = 0; i < g_trail_count; ++i) {
        const trail_point& point = g_trail[i];
        const float age = now - point.time;
        if (age > life) {
            have_previous = false;
            continue;
        }

        visuals::vec3 world = point.position;
        world.z += k_lift;

        ImVec2 screen{};
        if (!visuals::world_to_screen(st.view, world, screen)) {
            have_previous = false;
            continue;
        }

        if (have_previous) {
            const float fade = 1.0f - age / life;
            ImU32 color = cfg.color;
            const auto alpha = static_cast<ImU32>(static_cast<float>((color >> 24) & 0xFFu) * fade);
            color = (color & 0x00FFFFFFu) | (alpha << 24);
            dl->AddLine(previous, screen, color, 0.8f + 1.2f * fade);
        }

        previous = screen;
        have_previous = true;
    }
}

}

void render() {
    const visuals::scene_state& st = visuals::state();
    visuals::settings& s = visuals::cfg();
    const visuals::effects_settings& cfg = s.effects;

    draw_hat(st);
    draw_trail(st);

    if (!cfg.hitmarker) return;
    if (!st.count) return;

    const float now = now_seconds();
    ImDrawList* dl = ImGui::GetForegroundDrawList();

    int write = 0;
    for (int i = 0; i < g_event_count; ++i) {
        const hit_event& event = g_events[i];
        const float age = now - event.time;
        const float life = cfg.impact_duration > 0.1f ? cfg.impact_duration : 1.0f;
        if (age > life) continue;
        g_events[write++] = event;

        const float fade = 1.0f - age / life;

        ImVec2 screen{};
        const bool onscreen = visuals::world_to_screen(st.view, event.position, screen);

        if (cfg.hitmarker) {
            const ImVec2 at = onscreen ? screen : ImVec2(ImGui::GetIO().DisplaySize.x * 0.5f,
                                                         ImGui::GetIO().DisplaySize.y * 0.5f);
            ImU32 color = cfg.hitmarker_color;
            const auto alpha = static_cast<ImU32>(static_cast<float>((color >> 24) & 0xFF) * fade);
            color = (color & 0x00FFFFFFu) | (alpha << 24);

            const float gap = 3.0f;
            const float len = 6.0f;
            dl->AddLine(ImVec2(at.x - gap - len, at.y - gap - len), ImVec2(at.x - gap, at.y - gap),
                        color, 1.5f);
            dl->AddLine(ImVec2(at.x + gap, at.y - gap), ImVec2(at.x + gap + len, at.y - gap - len),
                        color, 1.5f);
            dl->AddLine(ImVec2(at.x - gap, at.y + gap), ImVec2(at.x - gap - len, at.y + gap + len),
                        color, 1.5f);
            dl->AddLine(ImVec2(at.x + gap, at.y + gap), ImVec2(at.x + gap + len, at.y + gap + len),
                        color, 1.5f);
        }

    }
    g_event_count = write;
}

}
