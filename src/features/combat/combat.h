#pragma once

#include "features/visuals/visuals.h"

namespace vsp::combat {

enum part : unsigned {
    part_head = 1u << 0,
    part_neck = 1u << 1,
    part_chest = 1u << 2,
    part_stomach = 1u << 3,
    part_pelvis = 1u << 4,
    part_legs = 1u << 5,
};

inline constexpr unsigned part_default = part_head | part_neck | part_chest;

const char* const* part_names();
int part_count();

struct aim_settings {
    bool enabled = false;
    int key = 0;
    int mode = 0;
    bool usefov = true;
    int fov = 12;
    bool fov_circle = false;
    unsigned parts = part_default;
    bool usedelay = false;
    int delay = 120;
    int smooth = 6;
};

struct trigger_settings {
    bool enabled = false;
    int key = 0;
    int mode = 0;
    int part = 0;
    bool usedelay = false;
    int delay = 40;
};

struct settings {
    aim_settings aim;
    trigger_settings trigger;

    bool teamcheck = true;
    bool vischeck = false;
};

settings& cfg();

int bone_id_for_part(unsigned part);

bool visible(const visuals::player& p);
bool key_down(int vk);
bool activated(int key, int mode, bool& toggled, bool& previous);
void set_attack(std::uintptr_t client, bool down);

void aimbot_tick(bool menuopen);

void draw_fov_circle();
void triggerbot_tick(bool menuopen);
void render(bool menuopen);

}
