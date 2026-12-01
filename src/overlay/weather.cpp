#include "overlay/weather.h"

#include "features/visuals/visuals.h"

#include "imgui.h"

#include <chrono>
#include <cmath>
#include <cstdint>

namespace vsp::weather {

namespace {

settings g_settings{};

const char* const k_names[] = {"rain", "snow", "storm", "ash"};

constexpr float k_box_h = 2600.f;
constexpr float k_box_v = 1800.f;

float hash01(std::uint32_t value) {
    value ^= value >> 16;
    value *= 0x7feb352du;
    value ^= value >> 15;
    value *= 0x846ca68bu;
    value ^= value >> 16;
    return static_cast<float>(value & 0xFFFFFFu) / 16777216.f;
}

float clampf(float value, float low, float high) {
    return value < low ? low : (value > high ? high : value);
}

float wrap(float value, float size) {
    value = std::fmod(value, size);
    if (value < 0.f) value += size;
    return value;
}

float wrap_offset(float value, float size) {
    return wrap(value + size * 0.5f, size) - size * 0.5f;
}

ImU32 fade_colour(int r, int g, int b, float alpha) {
    const int a = static_cast<int>(clampf(alpha, 0.f, 1.f) * 255.f);
    return IM_COL32(r, g, b, a);
}

float clock_seconds() {
    static const auto start = std::chrono::steady_clock::now();
    return std::chrono::duration<float>(std::chrono::steady_clock::now() - start).count();
}

const visuals::vec3* local_eye(const visuals::scene_state& scene) {
    static visuals::vec3 eye{};

    const float* m = scene.view.m;
    const float tx = m[12];
    const float ty = m[13];
    const float tz = m[14];
    eye.x = -(m[0] * tx + m[4] * ty + m[8] * tz);
    eye.y = -(m[1] * tx + m[5] * ty + m[9] * tz);
    eye.z = -(m[2] * tx + m[6] * ty + m[10] * tz);

    const float length = eye.x * eye.x + eye.y * eye.y + eye.z * eye.z;
    if (!(length > 1.f) || length > 1.0e8f) return nullptr;
    return &eye;
}

void draw_rain(ImDrawList* draw, const visuals::matrix& view, const visuals::vec3& eye, float time,
               int count, float opacity, float wind, float speed, float slant) {
    const float fall = 1500.f * speed;
    const float drift = wind * 420.f;
    const ImVec2 screen = ImGui::GetIO().DisplaySize;

    for (int i = 0; i < count; ++i) {
        const std::uint32_t seed = static_cast<std::uint32_t>(i) * 2654435761u;

        const float rx = hash01(seed + 11u) * k_box_h;
        const float ry = hash01(seed + 37u) * k_box_h;
        const float rz = hash01(seed + 73u) * k_box_v;
        const float phase = hash01(seed + 101u);

        visuals::vec3 head{};
        head.x = eye.x + wrap_offset(rx + drift * time - eye.x, k_box_h);
        head.y = eye.y + wrap_offset(ry - eye.y, k_box_h);
        head.z = eye.z + wrap_offset(rz - time * fall * (0.85f + 0.3f * phase) - eye.z, k_box_v);

        visuals::vec3 tail = head;
        tail.z += fall * 0.028f;
        tail.x -= slant * fall * 0.028f;

        const float dx = head.x - eye.x;
        const float dy = head.y - eye.y;
        const float dz = head.z - eye.z;
        const float distance = std::sqrt(dx * dx + dy * dy + dz * dz);
        if (distance > k_box_h * 0.62f) continue;

        ImVec2 a{};
        ImVec2 b{};
        if (!visuals::world_to_screen(view, head, a) || !visuals::world_to_screen(view, tail, b))
            continue;
        if (a.x < -40.f || a.y < -40.f || a.x > screen.x + 40.f || a.y > screen.y + 40.f) continue;
        if (std::abs(b.y - a.y) < 0.6f && std::abs(b.x - a.x) < 0.6f) continue;

        const float near = clampf(1.f - distance / (k_box_h * 0.62f), 0.f, 1.f);
        const float bright = 0.45f + 0.55f * phase;
        const float thickness = clampf(900.f / (distance + 120.f) * 0.75f, 0.9f, 3.2f);
        const int alpha = static_cast<int>((0.22f + 0.48f * near) * bright * opacity * 255.f);

        if (near > 0.55f) {
            draw->AddLine(a, b, IM_COL32(150, 175, 215, alpha / 3), thickness * 2.6f);
        }
        draw->AddLine(a, b, IM_COL32(205, 220, 245, alpha), thickness);
    }
}

void draw_snow(ImDrawList* draw, const visuals::matrix& view, const visuals::vec3& eye, float time,
               int count, float opacity, float wind, float speed) {
    const ImVec2 screen = ImGui::GetIO().DisplaySize;

    for (int i = 0; i < count; ++i) {
        const std::uint32_t seed = static_cast<std::uint32_t>(i) * 2246822519u;

        const float rx = hash01(seed + 17u) * k_box_h;
        const float ry = hash01(seed + 41u) * k_box_h;
        const float rz = hash01(seed + 83u) * k_box_v;
        const float phase = hash01(seed + 127u);
        const float size = 0.55f + 1.15f * hash01(seed + 149u);

        const float fall = (46.f + 70.f * phase) * speed;
        visuals::vec3 point{};
        point.x = eye.x + wrap_offset(rx + std::sin(time * 0.9f + phase * 6.283f) * 55.f +
                                      wind * time * 120.f - eye.x, k_box_h);
        point.y = eye.y + wrap_offset(ry + std::cos(time * 0.7f + phase * 4.f) * 45.f - eye.y, k_box_h);
        point.z = eye.z + wrap_offset(rz - time * fall - eye.z, k_box_v);

        const float dx = point.x - eye.x;
        const float dy = point.y - eye.y;
        const float dz = point.z - eye.z;
        const float distance = std::sqrt(dx * dx + dy * dy + dz * dz);
        if (distance > k_box_h * 0.55f) continue;

        ImVec2 screen_point{};
        if (!visuals::world_to_screen(view, point, screen_point)) continue;
        if (screen_point.x < -20.f || screen_point.y < -20.f || screen_point.x > screen.x + 20.f ||
            screen_point.y > screen.y + 20.f)
            continue;

        const float near = clampf(1.f - distance / (k_box_h * 0.55f), 0.f, 1.f);
        const float radius = clampf(size * 760.f / (distance + 40.f), 0.7f, 6.5f);
        const float twinkle = 0.7f + 0.3f * std::sin(time * 2.6f + phase * 9.f);
        const int alpha = static_cast<int>((0.30f + 0.65f * near) * twinkle * opacity * 255.f);

        draw->AddCircleFilled(screen_point, radius * 2.f, IM_COL32(215, 228, 245, alpha / 4));
        draw->AddCircleFilled(screen_point, radius, IM_COL32(244, 249, 255, alpha));
    }
}

void draw_ash(ImDrawList* draw, const visuals::matrix& view, const visuals::vec3& eye, float time,
              int count, float opacity, float wind, float speed) {
    const ImVec2 screen = ImGui::GetIO().DisplaySize;

    for (int i = 0; i < count; ++i) {
        const std::uint32_t seed = static_cast<std::uint32_t>(i) * 3266489917u;

        const float rx = hash01(seed + 19u) * k_box_h;
        const float ry = hash01(seed + 53u) * k_box_h;
        const float rz = hash01(seed + 97u) * k_box_v;
        const float phase = hash01(seed + 131u);
        const float size = 0.5f + 1.0f * hash01(seed + 151u);

        const float rise = (26.f + 46.f * phase) * speed;
        visuals::vec3 point{};
        point.x = eye.x + wrap_offset(rx + std::sin(time * 0.75f + phase * 6.283f) * 70.f +
                                      wind * time * 90.f - eye.x, k_box_h);
        point.y = eye.y + wrap_offset(ry + std::cos(time * 0.55f + phase * 3.1f) * 60.f - eye.y, k_box_h);
        point.z = eye.z + wrap_offset(rz + time * rise - eye.z, k_box_v);

        const float dx = point.x - eye.x;
        const float dy = point.y - eye.y;
        const float dz = point.z - eye.z;
        const float distance = std::sqrt(dx * dx + dy * dy + dz * dz);
        if (distance > k_box_h * 0.5f) continue;

        ImVec2 screen_point{};
        if (!visuals::world_to_screen(view, point, screen_point)) continue;
        if (screen_point.x < -20.f || screen_point.y < -20.f || screen_point.x > screen.x + 20.f ||
            screen_point.y > screen.y + 20.f)
            continue;

        const float near = clampf(1.f - distance / (k_box_h * 0.5f), 0.f, 1.f);
        const float radius = clampf(size * 620.f / (distance + 50.f), 0.6f, 4.4f);
        const float flicker = 0.55f + 0.45f * std::sin(time * 5.5f + phase * 23.f);
        const int alpha = static_cast<int>((0.25f + 0.65f * near) * flicker * opacity * 255.f);

        draw->AddCircleFilled(screen_point, radius * 3.2f, IM_COL32(255, 120, 40, alpha / 5));
        draw->AddCircleFilled(screen_point, radius * 1.6f, IM_COL32(255, 150, 60, alpha / 3));
        draw->AddCircleFilled(screen_point, radius, IM_COL32(255, 196, 120, alpha));
    }
}

void draw_lightning(ImDrawList* draw, float time) {
    const float beat = time * 1.15f;
    const float segment = std::floor(beat);
    const float phase = beat - segment;
    const float roll = hash01(static_cast<std::uint32_t>(segment) * 7919u + 13u);
    if (roll < 0.62f) return;

    const float strike = std::exp(-phase * 9.f);
    const float after = std::exp(-std::abs(phase - 0.22f) * 42.f) * 0.55f;
    const float glow = static_cast<float>(clampf(strike + after, 0.f, 1.f));
    if (glow < 0.01f) return;

    const ImVec2 size = ImGui::GetIO().DisplaySize;
    draw->AddRectFilled(ImVec2{0.f, 0.f}, size, IM_COL32(200, 214, 255, static_cast<int>(70.f * glow)));
}

}

settings& cfg() { return g_settings; }

const char* const* names() { return k_names; }

void render() {
    if (!g_settings.enabled) return;

    const visuals::scene_state& scene = visuals::state();
    const visuals::vec3* eye = local_eye(scene);
    if (!eye) return;

    ImDrawList* draw = ImGui::GetBackgroundDrawList();
    if (!draw) return;

    const float time = std::fmod(clock_seconds(), 1024.f);
    const float opacity = clampf(g_settings.opacity, 0.f, 1.f);
    const float intensity = clampf(g_settings.intensity, 0.f, 1.f);
    const float speed = clampf(g_settings.speed, 0.2f, 3.f);
    const float wind = clampf(g_settings.wind, -1.f, 1.f);
    const int mode = g_settings.type < 0 ? 0 : (g_settings.type >= kind_count ? 0 : g_settings.type);

    if (mode == rain) {
        const int count = 200 + static_cast<int>(intensity * 1600.f);
        draw_rain(draw, scene.view, *eye, time, count, opacity, wind, speed, wind * 0.55f);
    } else if (mode == snow) {
        const int count = 150 + static_cast<int>(intensity * 1100.f);
        draw_snow(draw, scene.view, *eye, time, count, opacity, wind, speed);
    } else if (mode == storm) {
        const int count = 300 + static_cast<int>(intensity * 2400.f);
        draw_rain(draw, scene.view, *eye, time, count, opacity, wind * 1.25f, speed * 1.15f,
                  wind * 1.6f);
        if (g_settings.lightning) draw_lightning(draw, time);
    } else {
        const int count = 100 + static_cast<int>(intensity * 500.f);
        draw_ash(draw, scene.view, *eye, time, count, opacity, wind, speed);
    }
}

}
