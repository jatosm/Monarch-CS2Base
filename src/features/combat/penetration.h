#pragma once

#include <imgui.h>

namespace vsp::combat::penetration {

struct settings {
    bool enabled = false;

    int style = 0;
    float length = 6.f;
    float thickness = 1.2f;
    float spin = 0.f;
    float burst = 0.f;
    float burst_speed = 1.5f;

    ImU32 can_colour = IM_COL32(173, 192, 255, 255);
    ImU32 blocked_colour = IM_COL32(255, 112, 112, 220);
};

settings& cfg();

bool install();

void tick(bool menu_open = false);

}
