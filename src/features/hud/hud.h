#pragma once

#include <cstdint>

namespace vsp::hud {

struct settings {
    bool hitlogs = false;
    float hitlog_duration = 5.0f;

    bool velocity = false;
    bool bomb = false;
    bool bomb_damage = true;

    float scale = 1.0f;
};

settings& cfg();

void render(bool menu_open = false);

void on_player_hurt(void* event);

}
