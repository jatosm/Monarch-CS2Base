#pragma once

namespace vsp::sounds {

struct settings {
    bool hit = false;
    int hit_choice = 0;
    bool kill = false;
    int kill_choice = 0;
};

settings& cfg();

int name_count();
const char* const* hit_names();
const char* const* kill_names();

void play_hit();
void play_kill();

}
