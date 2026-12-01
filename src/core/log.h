#pragma once

#include <windows.h>

namespace vsp::log {

const wchar_t* file_path();

void set_module(HMODULE module);

void write(const char* format, ...);

const char* error(DWORD code);

}
