#include "features/visuals/glow.h"

#include "features/visuals/visuals.h"
#include "sdk/offsets.h"
#include "sdk/schema.h"

namespace vsp::visuals {

namespace {

constexpr std::uintptr_t k_glow = 0xDE8;
constexpr std::uintptr_t k_glow_type = 0x30;
constexpr std::uintptr_t k_glow_range = 0x38;
constexpr std::uintptr_t k_glow_range_min = 0x3C;
constexpr std::uintptr_t k_glow_color = 0x40;
constexpr std::uintptr_t k_glowing = 0x51;

bool pick_color(const cham_target& target, unsigned char& r, unsigned char& g, unsigned char& b,
                unsigned char& a) {
    if (!target.enabled) return false;

    const cham_layer* layer = nullptr;
    if (target.primary.enabled) layer = &target.primary;
    else if (target.secondary.enabled) layer = &target.secondary;
    else if (target.overlay.enabled) layer = &target.overlay;
    if (!layer) return false;

    const ImU32 color = layer->color;
    r = static_cast<unsigned char>(color & 0xFF);
    g = static_cast<unsigned char>((color >> 8) & 0xFF);
    b = static_cast<unsigned char>((color >> 16) & 0xFF);
    a = static_cast<unsigned char>((color >> 24) & 0xFF);

    const float opacity = layer->opacity / 100.0f;
    a = static_cast<unsigned char>(static_cast<float>(a) * (opacity < 0.0f ? 0.0f : opacity));
    return true;
}

void write_glow(std::uintptr_t pawn, unsigned char r, unsigned char g, unsigned char b,
                unsigned char a) {
    const std::uintptr_t glow = pawn + k_glow;

    const std::int32_t type = 3;
    const std::int32_t range = 0;
    const std::uint32_t color = static_cast<std::uint32_t>(r) |
                                (static_cast<std::uint32_t>(g) << 8) |
                                (static_cast<std::uint32_t>(b) << 16) |
                                (static_cast<std::uint32_t>(a) << 24);
    const bool glowing = true;

    write_bytes(glow + k_glow_type, &type, sizeof(type));
    write_bytes(glow + k_glow_range, &range, sizeof(range));
    write_bytes(glow + k_glow_range_min, &range, sizeof(range));
    write_bytes(glow + k_glow_color, &color, sizeof(color));
    write_bytes(glow + k_glowing, &glowing, sizeof(glowing));
}

void clear_glow(std::uintptr_t pawn) {
    const bool glowing = false;
    write_bytes(pawn + k_glow + k_glowing, &glowing, sizeof(glowing));
}

}

void apply_glow() {
    const scene_state& st = state();
    if (!st.count) return;

    settings& s = cfg();

    for (int i = 0; i < st.count; ++i) {
        const player& p = st.players[i];
        if (!p.pawn) continue;

        const cham_target& target = (p.pawn == st.local)
                                        ? s.cham_local
                                        : (p.team == st.localteam ? s.cham_ally : s.cham_enemy);

        unsigned char r = 0, g = 0, b = 0, a = 0;
        if (!target.glow || !pick_color(target, r, g, b, a)) {
            clear_glow(p.pawn);
            continue;
        }

        write_glow(p.pawn, r, g, b, a);
    }
}

}
