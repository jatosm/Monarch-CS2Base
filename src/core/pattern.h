#pragma once

#include <cstdint>

namespace vsp::pattern {

std::uintptr_t find(const char* module, const char* signature);

std::uintptr_t find_from(std::uintptr_t start, const char* module, const char* signature);

std::uintptr_t module_base(const char* module);

}
