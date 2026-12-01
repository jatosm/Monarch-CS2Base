#pragma once
namespace vsp::viewmodel {
struct settings {
    bool enabled = false;
    float offset_x = 0.0f;
    float offset_y = 0.0f;
    float offset_z = 0.0f;
    float fov = 68.0f;

    float scale = 1.0f;

    bool knife_other_hand = false;
    int knife_hand = 0;

    bool static_hands = false;
};
settings& cfg();
void tick();
bool install_viewbob();
}
