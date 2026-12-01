#include "features/visuals/visuals.h"

#include "sdk/offsets.h"
#include "menu/theme.h"

namespace vsp::visuals {

esp_indicators_layout draw_indicators(const player& p, ImDrawList* target) {
    settings& s = cfg();
    ImDrawList* dl = target ? target : ImGui::GetBackgroundDrawList();
    const bool preview = p.preview;

    const char* texts[3]{};
    bool has[3]{};
    const std::uintptr_t weapon = preview ? 0 : active_weapon(p);

    if (s.defusing && (preview || rd<std::uint8_t>(p.pawn + off::pawn::isdefusing))) {
        texts[0] = "defusing";
        has[0] = true;
    }
    if (s.planting && (preview || (weapon &&
                                   item_definition(weapon) == 49 &&
                                   rd<std::uint8_t>(weapon + off::c4::startedarming)))) {
        texts[1] = "planting";
        has[1] = true;
    }
    if (s.reloading &&
        (preview || (weapon && rd<std::uint8_t>(weapon + off::weapon::reloading)))) {
        texts[2] = "reloading";
        has[2] = true;
    }

    const float line_h = text_height();
    esp_indicators_layout out{};
    for (int i = 0; i < 3; ++i) {
        if (!has[i]) continue;
        const ImVec2 size = text_size(texts[i]);
        const ImVec4 slot = esp_text_slot(p, esp_order_indicators + i, s.indicator_side[i],
                                          s.indicator_lane[i], size.x, line_h);
        text(dl, ImVec2(slot.x, slot.y), s.colorindicators, texts[i]);
        out.rect[i] = slot;
        out.shown[i] = true;
    }
    return out;
}

}
