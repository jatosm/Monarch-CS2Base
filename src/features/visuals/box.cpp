#include "features/visuals/visuals.h"

#include "menu/theme.h"

namespace vsp::visuals {

void draw_box(const player& p, ImDrawList* target) {
    ImDrawList* dl = target ? target : ImGui::GetBackgroundDrawList();
    settings& cfg_ref = cfg();
    const ImVec2 min = box_min(p);
    const ImVec2 max = box_max(p);

    const float thickness = cfg_ref.box_thickness < 0.5f ? 0.5f : cfg_ref.box_thickness;
    const ImU32 outline = IM_COL32(0, 0, 0, 210);

    if (cfg_ref.boxstyle != 1) {
        if (cfg_ref.box_outline) {
            const float pad = thickness * 0.5f + 1.0f;
            dl->AddRect(ImVec2(min.x - pad, min.y - pad), ImVec2(max.x + pad, max.y + pad), outline,
                        0.0f, 0, thickness + 2.0f);
        }
        dl->AddRect(min, max, cfg_ref.colorbox, 0.0f, 0, thickness);
        return;
    }

    const float w = max.x - min.x;
    const float h = max.y - min.y;
    const float len = (w < h ? w : h) * 0.25f;

    struct seg {
        ImVec2 a, b;
    } segs[] = {
        { ImVec2(min.x, min.y), ImVec2(min.x + len, min.y) },
        { ImVec2(min.x, min.y), ImVec2(min.x, min.y + len) },
        { ImVec2(max.x - len, min.y), ImVec2(max.x, min.y) },
        { ImVec2(max.x, min.y), ImVec2(max.x, min.y + len) },
        { ImVec2(min.x, max.y - len), ImVec2(min.x, max.y) },
        { ImVec2(min.x, max.y), ImVec2(min.x + len, max.y) },
        { ImVec2(max.x, max.y - len), ImVec2(max.x, max.y) },
        { ImVec2(max.x - len, max.y), ImVec2(max.x, max.y) },
    };

    if (cfg_ref.box_outline)
        for (const seg& part : segs)
            dl->AddLine(ImVec2(part.a.x + 1.0f, part.a.y + 1.0f), ImVec2(part.b.x + 1.0f, part.b.y + 1.0f),
                        outline, thickness + 2.0f);

    for (const seg& part : segs)
        dl->AddLine(part.a, part.b, cfg_ref.colorbox, thickness);
}

}
