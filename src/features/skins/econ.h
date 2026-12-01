#pragma once

#include <cstdint>

namespace vsp::skins::econ {

bool init();
bool ready();

int weapon_count();
const char* weapon_name(int index);
const char* weapon_class(int index);
std::uint16_t weapon_def(int index);

int paint_count(int weapon_index);
const char* paint_name(int weapon_index, int slot);
int paint_id(int weapon_index, int slot);

int knife_count();
const char* knife_name(int index);
const char* knife_class(int index);
std::uint16_t knife_def(int index);
const char* knife_model(int index);

int knife_paint_count(int knife_index);
const char* knife_paint_name(int knife_index, int slot);
int knife_paint_id(int knife_index, int slot);

bool is_knife_def(std::uint16_t def_index);

int glove_count();
const char* glove_name(int index);
const char* glove_class(int index);
const char* glove_model(int index);
std::uint16_t glove_def(int index);

int agent_count();
const char* agent_name(int index);

const char* agent_image(int index);
const char* agent_class(int index);

int agent_team(int index);
std::uint16_t agent_def(int index);
const char* agent_model(int index);

int glove_kit_count(int glove_index);
const char* glove_kit_name(int glove_index, int slot);
int glove_kit_id(int glove_index, int slot);

int glove_paint_count();
const char* glove_paint_name(int slot);
int glove_paint_id(int slot);

int paint_slot_for_token(int category, int item, const char* token);

int kit_id_for_token(const char* token);

int skins_ready();
int skin_count(int category, int item);
int skin_kit(int category, int item, int slot);
const char* skin_name(int category, int item, int slot);
const char* skin_image(int category, int item, int slot);

}
