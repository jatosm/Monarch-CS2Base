#include "app/injector/process.h"

#include "core/log.h"

#include <tlhelp32.h>

#include <cwchar>

namespace vsp::inject {

namespace {

bool same_name(const wchar_t* a, const wchar_t* b) { return _wcsicmp(a, b) == 0; }

}

bool enable_debug_privilege() {
    HANDLE token = nullptr;
    if (!OpenProcessToken(GetCurrentProcess(), TOKEN_ADJUST_PRIVILEGES | TOKEN_QUERY, &token)) {
        log::write("privilege: OpenProcessToken failed: %s", log::error(GetLastError()));
        return false;
    }

    LUID luid{};
    bool ok = LookupPrivilegeValueW(nullptr, L"SeDebugPrivilege", &luid) != 0;
    if (ok) {
        TOKEN_PRIVILEGES privileges{};
        privileges.PrivilegeCount = 1;
        privileges.Privileges[0].Luid = luid;
        privileges.Privileges[0].Attributes = SE_PRIVILEGE_ENABLED;
        ok = AdjustTokenPrivileges(token, FALSE, &privileges, sizeof(privileges), nullptr,
                                   nullptr) &&
             GetLastError() == ERROR_SUCCESS;
    }
    log::write("privilege: SeDebugPrivilege %s", ok ? "enabled" : "not granted");
    CloseHandle(token);
    return ok;
}

target::~target() { close(); }

bool target::attach(DWORD pid) {
    close();
    log::write("attach: opening pid %lu", pid);
    enable_debug_privilege();
    handle_ = OpenProcess(PROCESS_CREATE_THREAD | PROCESS_QUERY_INFORMATION | PROCESS_VM_OPERATION |
                              PROCESS_VM_READ | PROCESS_VM_WRITE,
                          FALSE, pid);
    if (!handle_) {
        log::write("attach: OpenProcess(%lu) failed: %s", pid, log::error(GetLastError()));
        return false;
    }
    pid_ = pid;
    log::write("attach: handle=%p", handle_);
    return true;
}

bool target::attach(const wchar_t* name) {
    const DWORD pid = find_process(name);
    if (!pid) {
        log::write("attach: process %ls not found", name);
        return false;
    }
    return attach(pid);
}

void target::close() {
    if (handle_) CloseHandle(handle_);
    handle_ = nullptr;
    pid_ = 0;
}

DWORD find_process(const wchar_t* name) {
    HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (snapshot == INVALID_HANDLE_VALUE) {
        log::write("find: CreateToolhelp32Snapshot failed: %s", log::error(GetLastError()));
        return 0;
    }

    PROCESSENTRY32W entry{ sizeof(entry) };
    DWORD pid = 0;
    if (Process32FirstW(snapshot, &entry)) {
        do {
            if (same_name(entry.szExeFile, name)) {
                pid = entry.th32ProcessID;
                break;
            }
        } while (Process32NextW(snapshot, &entry));
    }
    CloseHandle(snapshot);
    log::write("find: %ls -> pid %lu", name, pid);
    return pid;
}

std::uintptr_t module_base(HANDLE process, const wchar_t* module) {
    const DWORD pid = GetProcessId(process);
    if (!pid) return 0;

    HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid);
    if (snapshot == INVALID_HANDLE_VALUE) return 0;

    MODULEENTRY32W entry{ sizeof(entry) };
    std::uintptr_t base = 0;
    if (Module32FirstW(snapshot, &entry)) {
        do {
            if (same_name(entry.szModule, module)) {
                base = reinterpret_cast<std::uintptr_t>(entry.modBaseAddr);
                break;
            }
        } while (Module32NextW(snapshot, &entry));
    }
    CloseHandle(snapshot);
    return base;
}

}
