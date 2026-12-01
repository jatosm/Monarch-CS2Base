#include "features/visuals/visuals.h"

#include "menu/theme.h"

namespace vsp::visuals {

ImVec4 draw_name(const player& p, ImDrawList* target) {
    settings& s = cfg();
    if (!p.hasname || !s.name) return ImVec4{ 0.f, 0.f, 0.f, 0.f };

    ImDrawList* dl = target ? target : ImGui::GetBackgroundDrawList();
    const ImVec2 size = text_size(p.name);
    const ImVec4 slot =
        esp_text_slot(p, esp_order_name, s.name_side, s.name_lane, size.x, size.y);
    text(dl, ImVec2(slot.x, slot.y), s.colorname, p.name);
    return slot;
}

}
