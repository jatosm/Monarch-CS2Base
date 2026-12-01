#include "features/misc/deatheffect.h"

#include "features/misc/sounds.h"

#include "core/log.h"
#include "core/pattern.h"
#include "features/misc/tracer.h"
#include "features/visuals/chams.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"

#include <cmath>

namespace vsp::death_effect {

namespace {

constexpr int k_max_bursts = 6;

struct burst {
    visuals::vec3 feet{};
    visuals::vec3 head{};
    visuals::vec3 bone[visuals::bone_count]{};
    std::uintptr_t pawn = 0;
    bool has_bones = false;
    float time = 0.0f;
    float seed = 0.0f;
};

burst g_bursts[k_max_bursts]{};
int g_burst_count = 0;
unsigned long g_seen_deaths = 0;

float hash01(std::uint32_t x) {
    x ^= x >> 16;
    x *= 0x7FEB352Du;
    x ^= x >> 15;
    x *= 0x846CA68Bu;
    x ^= x >> 16;
    return static_cast<float>(x) * (1.0f / 4294967296.0f);
}

float clamp01(float v) { return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v); }

float ease_out(float t) {
    const float inv = 1.0f - clamp01(t);
    return 1.0f - inv * inv * inv;
}

ImU32 with_fade(ImU32 color, float fade) {
    if (fade < 0.0f) fade = 0.0f;
    if (fade > 1.0f) fade = 1.0f;
    const auto alpha = static_cast<ImU32>(static_cast<float>((color >> 24) & 0xFF) * fade);
    return (color & 0x00FFFFFFu) | (alpha << 24);
}

ImU32 brighten(ImU32 color, float amount) {
    if (amount < 0.0f) amount = 0.0f;
    if (amount > 1.0f) amount = 1.0f;
    const auto mix = [&](int shift) -> ImU32 {
        const float channel = static_cast<float>((color >> shift) & 0xFF);
        const float white = 255.0f;
        return static_cast<ImU32>(channel + (white - channel) * amount) << shift;
    };
    return (color & 0xFF000000u) | mix(0) | mix(8) | mix(16);
}

bool project(const visuals::scene_state& st, const visuals::vec3& point, ImVec2& out) {
    return visuals::world_to_screen(st.view, point, out);
}

bool is_zero(const visuals::vec3& v) {
    return v.x == 0.0f && v.y == 0.0f && v.z == 0.0f;
}

void glow_dot(ImDrawList* dl, const ImVec2& at, float radius, ImU32 color, float alpha) {
    if (radius < 1.0f) return;
    for (int i = 0; i < 5; ++i) {
        const float t = static_cast<float>(i) / 4.0f;
        const float r = radius * (1.0f - t * 0.72f);
        const float a = alpha * (0.07f + t * 0.10f);
        dl->AddCircleFilled(at, r, with_fade(color, a), 40);
    }
}

}

void on_event(void* event) {
    if (!event) return;

    const visuals::effects_settings& cfg = visuals::cfg().effects;

    const std::uintptr_t attacker = tracer::event_controller(event, "attacker");
    const std::uintptr_t victim = tracer::event_controller(event, "userid");
    const std::uintptr_t local = visuals::rd<std::uintptr_t>(
        pattern::module_base("client.dll") + off::client::playercontroller);

    if (g_seen_deaths < 3) {
        ++g_seen_deaths;
        log::write("deatheffect: player_death attacker=%p victim=%p local=%p enabled=%d",
                   reinterpret_cast<void*>(attacker), reinterpret_cast<void*>(victim),
                   reinterpret_cast<void*>(local), cfg.death_effect ? 1 : 0);
    }

    if (!attacker || !victim || attacker == victim) return;
    if (!local || attacker != local) return;

    sounds::play_kill();

    if (!cfg.death_effect) return;

    const visuals::scene_state& st = visuals::state();
    const visuals::player* dead = nullptr;

    for (int i = 0; i < st.count; ++i) {
        if (st.players[i].pawn && st.players[i].controller == victim) {
            dead = &st.players[i];
            break;
        }
    }

    if (!dead) {
        log::write("deatheffect: no cached player for victim=%p",
                   reinterpret_cast<void*>(victim));
        return;
    }

    visuals::vec3 feet = dead->origin;
    visuals::vec3 head = feet;
    if (dead->hasbones) {
        const visuals::vec3 node = dead->bone[visuals::bone_head];
        if (!is_zero(node)) head = node;
    }
    if (head.z < feet.z) head = feet;

    log::write("deatheffect: burst at %.1f %.1f %.1f (head %.1f, bones=%d)", feet.x, feet.y,
               feet.z, head.z, dead->hasbones ? 1 : 0);

    chams::set_death_highlight(dead->pawn, IM_COL32(255, 255, 255, 255), 0.55f);

    if (g_burst_count >= k_max_bursts) {
        for (int i = 1; i < k_max_bursts; ++i) g_bursts[i - 1] = g_bursts[i];
        --g_burst_count;
    }

    burst& slot = g_bursts[g_burst_count++];
    slot.feet = feet;
    slot.head = head;
    slot.pawn = dead->pawn;
    slot.has_bones = dead->hasbones;
    for (int b = 0; b < visuals::bone_count; ++b) slot.bone[b] = dead->bone[b];
    slot.time = tracer::current_time();
    slot.seed = hash01(static_cast<std::uint32_t>(reinterpret_cast<std::uintptr_t>(event)));
}

void render() {
    const visuals::effects_settings& cfg = visuals::cfg().effects;
    if (!cfg.death_effect || !g_burst_count) return;

    const visuals::scene_state& st = visuals::state();
    if (!st.count || !st.local) return;

    const float now = tracer::current_time();
    const float duration = cfg.death_duration > 0.1f ? cfg.death_duration : 0.1f;
    const float scale = cfg.death_scale > 0.05f ? cfg.death_scale : 0.05f;

    const ImU32 base_color = cfg.death_color;
    const ImU32 glow = brighten(base_color, 0.55f);
    const ImU32 hot = brighten(base_color, 0.9f);
    const ImU32 white = IM_COL32(255, 255, 255, 255);
    const ImU32 smoke_color = IM_COL32(206, 206, 212, 255);

    ImDrawList* dl = ImGui::GetForegroundDrawList();

    int write = 0;
    for (int i = 0; i < g_burst_count; ++i) {
        const float elapsed = now - g_bursts[i].time;
        if (elapsed < 0.0f || elapsed > duration) continue;

        const burst& b = g_bursts[i];
        g_bursts[write++] = b;

        const float p = clamp01(elapsed / duration);
        const float grow = ease_out(p);
        const float fade = 1.0f - p;

        float px_scale = 1.0f;
        {
            ImVec2 top{};
            ImVec2 bottom{};
            if (project(st, b.head, top) && project(st, b.feet, bottom)) {
                const float height = std::sqrt((top.x - bottom.x) * (top.x - bottom.x) +
                                               (top.y - bottom.y) * (top.y - bottom.y));
                px_scale = height / 210.0f;
                if (px_scale < 0.45f) px_scale = 0.45f;
                if (px_scale > 2.2f) px_scale = 2.2f;
            }
        }

        const visuals::vec3 chest = b.has_bones && !is_zero(b.bone[visuals::bone_spine2])
                                        ? b.bone[visuals::bone_spine2]
                                        : visuals::vec3{ (b.feet.x + b.head.x) * 0.5f,
                                                         (b.feet.y + b.head.y) * 0.5f,
                                                         (b.feet.z + b.head.z) * 0.5f };

        {
            ImVec2 floor{};
            if (project(st, visuals::vec3{ b.feet.x, b.feet.y, b.feet.z + 1.0f }, floor))
                glow_dot(dl, floor, 52.0f * px_scale, IM_COL32(140, 180, 255, 255), fade * 0.22f);

            const float column = 95.0f * scale * grow;
            const float column_fade = fade * fade * 0.5f;
            ImVec2 base{};
            ImVec2 top{};
            if (project(st, chest, base) &&
                project(st, visuals::vec3{ chest.x, chest.y, chest.z + column }, top)) {
                dl->AddLine(base, top, with_fade(glow, column_fade * 0.30f), 11.0f);
                dl->AddLine(base, top, with_fade(hot, column_fade * 0.45f), 4.5f);
                dl->AddLine(base, top, with_fade(white, column_fade), 1.6f);
            }
        }

        const float body_fade = 1.0f - clamp01(p / 0.62f);
        if (body_fade > 0.01f) {
            const ImU32 haze = IM_COL32(140, 180, 255, 255);

            ImVec2 chest_screen{};
            if (project(st, chest, chest_screen))
                glow_dot(dl, chest_screen, 78.0f * px_scale, haze, body_fade * 0.20f);

            ImVec2 head_screen{};
            if (project(st, b.head, head_screen))
                glow_dot(dl, head_screen, 30.0f * px_scale, white, body_fade * 0.30f);
        }

        {
            const float flash = 1.0f - clamp01(p / 0.34f);
            if (flash > 0.01f) {
                ImVec2 at{};
                if (project(st, chest, at)) {
                    const float radius = (18.0f + 82.0f * ease_out(clamp01(p / 0.22f))) * px_scale;
                    glow_dot(dl, at, radius, hot, flash * 0.75f);
                    dl->AddCircleFilled(at, radius * 0.22f, with_fade(white, flash * 0.85f), 40);
                }
            }
        }

        {
            constexpr int k_embers = 46;
            const float life = 1.0f - clamp01(elapsed / (duration * 0.85f));

            for (int e = 0; e < k_embers; ++e) {
                const float r1 = hash01(e * 3u + 1u);
                const float r2 = hash01(e * 3u + 2u);
                const float r3 = hash01(e * 3u + 3u);

                const float angle = r1 * 6.2831853f + 6.2831853f * b.seed;
                const float speed = (25.0f + r2 * 95.0f) * scale;
                const float lift = (30.0f + r3 * 150.0f) * scale;

                const auto at = [&](float time) {
                    return visuals::vec3{
                        b.feet.x + std::cos(angle) * speed * time,
                        b.feet.y + std::sin(angle) * speed * time,
                        b.feet.z + 20.0f * scale + lift * time - 0.5f * 210.0f * time * time,
                    };
                };

                const visuals::vec3 tail = at(elapsed);
                const visuals::vec3 tip = at(elapsed + 0.05f);

                ImVec2 tail_screen{};
                ImVec2 tip_screen{};
                if (!project(st, tail, tail_screen) || !project(st, tip, tip_screen)) continue;

                dl->AddLine(tail_screen, tip_screen, with_fade(white, life * 0.85f), 1.7f);
                if (e % 7 == 0) glow_dot(dl, tip_screen, 5.0f * px_scale, hot, life * 0.5f);
            }
        }

        {
            constexpr int k_puffs = 9;
            for (int s = 0; s < k_puffs; ++s) {
                const float r1 = hash01(s * 5u + 11u) - 0.5f;
                const float r2 = hash01(s * 5u + 12u) - 0.5f;

                const visuals::vec3 center{
                    b.feet.x + r1 * 26.0f * scale,
                    b.feet.y + r2 * 26.0f * scale,
                    b.feet.z + (30.0f + static_cast<float>(s) * 17.0f + 70.0f * p) * scale,
                };

                ImVec2 screen{};
                if (!project(st, center, screen)) continue;

                const float radius = (10.0f + 26.0f * p) * px_scale;
                dl->AddCircleFilled(screen, radius, with_fade(smoke_color, fade * 0.055f), 24);
            }
        }
    }

    g_burst_count = write;
}

}
