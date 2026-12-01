#pragma once

#include <windows.h>

#include <cstdint>

namespace vsp::inject {

bool enable_debug_privilege();

class target {
public:
    target() = default;
    ~target();
    target(const target&) = delete;
    target& operator=(const target&) = delete;

    bool attach(DWORD pid);
    bool attach(const wchar_t* name);
    void close();

    HANDLE handle() const { return handle_; }
    DWORD pid() const { return pid_; }

private:
    HANDLE handle_ = nullptr;
    DWORD pid_ = 0;
};

DWORD find_process(const wchar_t* name);
std::uintptr_t module_base(HANDLE process, const wchar_t* module);

}
