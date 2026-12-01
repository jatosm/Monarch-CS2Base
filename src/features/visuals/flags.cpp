#include "features/visuals/visuals.h"

#include "sdk/offsets.h"
#include "menu/theme.h"

#include <windows.h>

#include <cstdio>

namespace vsp::visuals {

namespace {

bool c4_in_hand(const player& p) {
    const std::uintptr_t weapon = active_weapon(p);
    return weapon && item_definition(weapon) == 49;
}

bool c4_in_inventory(const player& p) {
    if (!p.weaponservices) return false;
    const int count = rd<int>(p.weaponservices + off::weaponservices::myweapons);
    const std::uintptr_t list =
        rd<std::uintptr_t>(p.weaponservices + off::weaponservices::myweapons + 8);
    if (!list || count <= 0 || count > 64) return false;
    for (int i = 0; i < count; ++i) {
        const std::uintptr_t weapon =
            entity_from_handle(p.system, rd<std::uint32_t>(list + 4 * i));
        if (weapon && item_definition(weapon) == 49) return true;
    }
    return false;
}

bool has_gear(const player& p, std::uintptr_t services_offset, std::uintptr_t controller_offset) {
    if (p.pawn) {
        const std::uintptr_t services = rd<std::uintptr_t>(p.pawn + off::pawn::itemservices);
        if (services && rd<std::uint8_t>(services + services_offset)) return true;
    }
    return p.controller && rd<std::uint8_t>(p.controller + controller_offset);
}

}

esp_flags_layout draw_flags(const player& p, ImDrawList* target) {
    settings& s = cfg();
    flags& f = s.flag;
    ImDrawList* dl = target ? target : ImGui::GetBackgroundDrawList();
    const bool preview = p.preview;

    char texts[8][24]{};
    ImU32 colours[8]{};
    bool shown[8]{};
    ImVec2 sizes[8]{};

    if (f.money && (preview || p.moneyservices)) {
        wsprintfA(texts[0], "$%d", preview ? 8000 : rd<int>(p.moneyservices + off::controller::account));
        colours[0] = IM_COL32(140, 220, 140, 255);
        shown[0] = true;
    }
    if (f.c4 && (preview || c4_in_inventory(p))) {
        std::snprintf(texts[1], sizeof(texts[1]), "%s", "c4");
        colours[1] = ui::accentlite;
        shown[1] = true;
    }
    if (f.c4holder && (preview || c4_in_hand(p))) {
        std::snprintf(texts[2], sizeof(texts[2]), "%s", "c4 holder");
        colours[2] = ui::accentlite;
        shown[2] = true;
    }
    if (f.scoped && (preview || rd<std::uint8_t>(p.pawn + off::pawn::isscoped))) {
        std::snprintf(texts[3], sizeof(texts[3]), "%s", "scoped");
        colours[3] = s.colorflags;
        shown[3] = true;
    }
    if (f.flashed && (preview || rd<float>(p.pawn + off::pawn::flashduration) > 0.1f)) {
        std::snprintf(texts[4], sizeof(texts[4]), "%s", "flashed");
        colours[4] = s.colorflags;
        shown[4] = true;
    }
    if (f.helmet && (preview || has_gear(p, off::itemservices::hashelmet, off::controller::hashelmet))) {
        std::snprintf(texts[5], sizeof(texts[5]), "%s", "helmet");
        colours[5] = s.colorflags;
        shown[5] = true;
    }
    if (f.kit && (preview || has_gear(p, off::itemservices::hasdefuser, off::controller::hasdefuser))) {
        std::snprintf(texts[6], sizeof(texts[6]), "%s", "kit");
        colours[6] = IM_COL32(255, 214, 140, 255);
        shown[6] = true;
    }
    if (f.defusing && (preview || rd<std::uint8_t>(p.pawn + off::pawn::isdefusing))) {
        std::snprintf(texts[7], sizeof(texts[7]), "%s", "defusing");
        colours[7] = IM_COL32(255, 120, 120, 255);
        shown[7] = true;
    }

    const float line_h = text_height();
    esp_flags_layout out{};
    for (int i = 0; i < 8; ++i) {
        if (!shown[i]) continue;
        sizes[i] = text_size(texts[i]);
        const ImVec4 slot = esp_text_slot(p, esp_order_flags + i, s.flag_side[i],
                                          s.flag_lane[i], sizes[i].x, line_h);
        text(dl, ImVec2(slot.x, slot.y), colours[i], texts[i]);
        out.rect[i] = slot;
        out.shown[i] = true;
    }
    return out;
}

}
