#pragma once

#include <cstdint>

namespace vsp::chams {

void set_death_highlight(std::uintptr_t pawn, std::uint32_t color, float seconds);

void update_targets();

bool install();

}
