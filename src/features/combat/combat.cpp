#include "features/combat/combat.h"

#include "sdk/offsets.h"

#include <windows.h>

namespace vsp::combat {

namespace {

const char* const g_parts[] = { "head", "neck", "chest", "stomach", "pelvis", "legs" };

}

const char* const* part_names() { return g_parts; }
int part_count() { return 6; }

settings& cfg() {
    static settings value;
    return value;
}

int bone_id_for_part(unsigned part) {
    switch (part) {
    case part_head: return visuals::bone_head;
    case part_neck: return visuals::bone_neck;
    case part_chest: return visuals::bone_spine2;
    case part_stomach: return visuals::bone_spine1;
    case part_pelvis: return visuals::bone_pelvis;
    case part_legs: return visuals::bone_lcalf;
    default: return -1;
    }
}

bool visible(const visuals::player& p) {
    return visuals::rd<std::uint8_t>(p.pawn + off::pawn::spotted) != 0;
}

bool key_down(int vk) { return vk != 0 && (GetAsyncKeyState(vk) & 0x8000) != 0; }

bool activated(int key, int mode, bool& toggled, bool& previous) {
    if (key == 0) return true;
    const bool down = key_down(key);
    if (mode == 1) {
        if (down && !previous) toggled = !toggled;
        previous = down;
        return toggled;
    }
    previous = down;
    return down;
}

void set_attack(std::uintptr_t client, bool down) {
    if (!client) return;
    const int state = down ? 65537 : 0;
    visuals::write_bytes(client + off::buttons::attack, &state, sizeof(state));
}

void render(bool menuopen) {
    aimbot_tick(menuopen);
    triggerbot_tick(menuopen);
    draw_fov_circle();
}

}
