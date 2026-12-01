#pragma once

#include <cstdint>

namespace vsp::tracer {

bool install();

void render();

std::uintptr_t event_controller(void* event, const char* key);
float event_float(void* event, const char* key, float default_value);
int event_int(void* event, const char* key, int default_value);

float current_time();

}
