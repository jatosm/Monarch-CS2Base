#pragma once

#include <cstddef>
#include <cstdint>

namespace vsp::detour {

bool install(void* target, void* hook, void** original);

std::size_t last_length();

}
