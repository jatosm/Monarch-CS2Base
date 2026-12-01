#pragma once
#include <cstdint>

namespace vsp::cvar {

    bool ready();
    bool set_float(const char* name, float value);

    std::uintptr_t find(const char* name);
    bool set_float_at(std::uintptr_t cvar, float value);
    float get_float(const char* name, float fallback);

    bool get_bool_at(std::uintptr_t cvar, bool fallback);
}
