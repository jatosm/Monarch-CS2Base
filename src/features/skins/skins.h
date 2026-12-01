#pragma once

namespace vsp::skins {

enum { k_item_slots = 64 };

struct loadout {
    int weapon = 0;
    int weapon_kits[ k_item_slots ]{};

    int knife = 0;
    int knife_kits[ k_item_slots ]{};

    int glove = 0;
    int glove_kits[ k_item_slots ]{};

    float wear = 0.01f;
    int seed = 0;
    int stattrak = 0;

    bool agent_enabled = false;
    int agent = 0;
};

struct settings {

    int side = 0;
    loadout sides[2];

    loadout& edit() { return sides[side == 1 ? 1 : 0]; }
    const loadout& for_team(int team) const { return sides[team == 3 ? 1 : 0]; }
};

settings& cfg();

void tick();

void frame_stage(int stage);
void set_frame_stage_hook(bool installed);

}
