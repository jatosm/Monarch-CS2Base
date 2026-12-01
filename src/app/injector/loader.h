#pragma once

#include <windows.h>

#include <cstdint>
#include <string>

namespace vsp::inject {

std::uintptr_t inject(HANDLE process, const wchar_t* dll, std::wstring& error);

}
