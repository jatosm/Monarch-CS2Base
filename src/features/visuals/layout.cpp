#include "features/visuals/visuals.h"

#include <algorithm>
#include <cstring>

namespace vsp::visuals {
namespace {

constexpr int kSideCount = 4;
constexpr int kLaneCount = 3;

int g_placed[ kSideCount ][ kLaneCount ]{ };

float bar_thickness(const settings& s, int side) {
    float thickness = 0.0f;
    if (s.health && s.health_side == side)
        thickness += std::max(1.0f, s.health_thickness) + 2.0f;
    if (s.armor && s.armor_side == side)
        thickness += std::max(1.0f, s.armor_thickness) + 2.0f;
    return thickness;
}

}

float esp_bar_extent(const player& p, int side) {
    (void)p;
    return 3.0f + bar_thickness(cfg(), std::clamp(side, 0, 3));
}

esp_bar_geometry esp_bar_rect(const player& p, int side, float thickness, float push) {
    const ImVec2 mn = box_min(p);
    const ImVec2 mx = box_max(p);
    const float t = std::max(1.0f, thickness);
    const float offset = 3.0f + push;

    esp_bar_geometry bar{};
    bar.side = std::clamp(side, 0, 3);
    switch (bar.side) {
    case esp_side_right:
        bar.min = ImVec2(mx.x + offset, mn.y);
        bar.max = ImVec2(mx.x + offset + t, mx.y);
        break;
    case esp_side_top:
        bar.min = ImVec2(mn.x, mn.y - offset - t);
        bar.max = ImVec2(mx.x, mn.y - offset);
        break;
    case esp_side_bottom:
        bar.min = ImVec2(mn.x, mx.y + offset);
        bar.max = ImVec2(mx.x, mx.y + offset + t);
        break;
    default:
        bar.min = ImVec2(mn.x - offset - t, mn.y);
        bar.max = ImVec2(mn.x - offset, mx.y);
        break;
    }
    return bar;
}

void esp_reset_text_slots( ) {
    std::memset( g_placed, 0, sizeof( g_placed ) );
}

ImVec4 esp_text_slot(const player& p, int order, int side, int lane, float width,
                     float height) {
    (void)order;
    const ImVec2 mn = box_min(p);
    const ImVec2 mx = box_max(p);
    side = std::clamp(side, 0, 3);
    lane = std::clamp(lane, 0, 2);

    const float push = esp_bar_extent(p, side);
    constexpr float gap = 6.0f;

    float x = mx.x + gap + push;
    float y = mx.y + gap + push;
    switch (side) {
    case esp_side_left:
        x = mn.x - gap - push - width;
        break;
    case esp_side_right:
        x = mx.x + gap + push;
        break;
    case esp_side_top:
        y = mn.y - gap - push - height;
        break;
    default:
        y = mx.y + gap + push;
        break;
    }

    if (side == esp_side_left || side == esp_side_right) {
        switch (lane) {
        case 0: y = mn.y; break;
        case 1: y = (mn.y + mx.y) * 0.5f - height * 0.5f; break;
        default: y = mx.y - height; break;
        }
    } else {
        switch (lane) {
        case 0: x = mn.x; break;
        case 1: x = (mn.x + mx.x) * 0.5f - width * 0.5f; break;
        default: x = mx.x - width; break;
        }
    }

    const float step = height + 1.0f;
    const int placed = g_placed[side][lane];
    if (placed > 0)
    {
        if (side == esp_side_top)
            y -= step * static_cast<float>(placed);
        else if (side == esp_side_bottom)
            y += step * static_cast<float>(placed);
        else if (lane == 0)
            y += step * static_cast<float>(placed);
        else if (lane == 2)
            y -= step * static_cast<float>(placed);
        else
        {
            const float rows = static_cast<float>((placed + 1) / 2);
            y += (placed % 2 == 1) ? step * rows : -step * rows;
        }
    }
    ++g_placed[side][lane];

    x = std::max(1.0f, x);
    y = std::max(1.0f, y);
    return ImVec4{ x, y, x + width, y + height };
}

}
