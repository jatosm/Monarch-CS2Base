#include "features/visuals/visuals.h"

#include "menu/theme.h"

#include <algorithm>
#include <cstdio>

namespace vsp::visuals {

ImVec4 draw_health(const player& p, ImDrawList* target) {
    settings& s = cfg();
    if (!s.health) return ImVec4{ 0.f, 0.f, 0.f, 0.f };
    ImDrawList* dl = target ? target : ImGui::GetBackgroundDrawList();

    const float thickness = std::max(1.0f, s.health_thickness);
    const esp_bar_geometry bar = esp_bar_rect(p, s.health_side, thickness, 0.0f);
    const bool vertical = bar.side == esp_side_left || bar.side == esp_side_right;

    const float clamped =
        std::clamp(smooth_bar_fraction(p.pawn, static_cast<float>(p.health) / 100.0f, s.health_smooth),
                   0.0f, 1.0f);

    ImVec2 fill_min = bar.min;
    ImVec2 fill_max = bar.max;
    if (vertical) {
        const float h = bar.max.y - bar.min.y;
        fill_min.y = bar.max.y - h * clamped;
    } else {
        const float w = bar.max.x - bar.min.x;
        fill_max.x = bar.min.x + w * clamped;
    }

    dl->AddRect(ImVec2(bar.min.x - 1.0f, bar.min.y - 1.0f),
                ImVec2(bar.max.x + 1.0f, bar.max.y + 1.0f), IM_COL32(0, 0, 0, 190), 0.0f,
                0, 2.0f);

    if (s.health_gradient)
        dl->AddRectFilledMultiColor(fill_min, fill_max, s.colorhealth, s.colorhealth,
                                    s.colorhealth2, s.colorhealth2);
    else
        dl->AddRectFilled(fill_min, fill_max, s.colorhealth);

    if (s.health_text) {
        char buffer[16]{};
        std::snprintf(buffer, sizeof(buffer), "%d", p.health);
        const ImVec2 size = text_size(buffer);
        ImVec2 at{};

        if (vertical) {
            const float mid = (bar.min.y + bar.max.y) * 0.5f - size.y * 0.5f;
            at = ImVec2(bar.side == esp_side_left ? bar.min.x - 5.0f - size.x : bar.max.x + 5.0f,
                        mid);
        } else {
            at = ImVec2((bar.min.x + bar.max.x) * 0.5f - size.x * 0.5f,
                        bar.side == esp_side_top ? bar.min.y - size.y - 2.0f : bar.max.y + 2.0f);
        }
        text(dl, at, s.colorhealth, buffer);
    }

    return ImVec4{ bar.min.x - 1.0f, bar.min.y - 1.0f, bar.max.x + 1.0f, bar.max.y + 1.0f };
}

}
