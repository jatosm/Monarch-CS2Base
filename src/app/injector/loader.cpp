#include "app/injector/loader.h"

#include "core/log.h"
#include "app/injector/process.h"

#include <cstring>
#include <cwchar>

namespace vsp::inject {

namespace {

bool call_load(HANDLE process, const wchar_t* path, std::uintptr_t remote_load,
               std::uintptr_t remote_error, std::uintptr_t path_address,
               std::uintptr_t error_address, DWORD& result, DWORD& last_error,
               std::wstring& error) {
    std::uint8_t code[] = {
        0x48, 0x83, 0xEC, 0x28,
        0x48, 0xB9, 0, 0, 0, 0, 0, 0, 0, 0,
        0x48, 0xB8, 0, 0, 0, 0, 0, 0, 0, 0,
        0xFF, 0xD0,
        0x48, 0x89, 0xC3,
        0x48, 0xB8, 0, 0, 0, 0, 0, 0, 0, 0,
        0xFF, 0xD0,
        0x48, 0xB9, 0, 0, 0, 0, 0, 0, 0, 0,
        0x89, 0x01,
        0x48, 0x89, 0xD8,
        0x48, 0x83, 0xC4, 0x28,
        0xC3
    };
    std::memcpy(code + 6, &path_address, sizeof(path_address));
    std::memcpy(code + 16, &remote_load, sizeof(remote_load));
    std::memcpy(code + 31, &remote_error, sizeof(remote_error));
    std::memcpy(code + 43, &error_address, sizeof(error_address));

    void* stub = VirtualAllocEx(process, nullptr, sizeof(code), MEM_COMMIT | MEM_RESERVE,
                                PAGE_EXECUTE_READWRITE);
    if (!stub) {
        error = L"cannot allocate the loader stub";
        log::write("loader: stub VirtualAllocEx failed: %s", log::error(GetLastError()));
        return false;
    }
    if (!WriteProcessMemory(process, stub, code, sizeof(code), nullptr)) {
        error = L"cannot write the loader stub";
        log::write("loader: stub WriteProcessMemory failed: %s", log::error(GetLastError()));
        VirtualFreeEx(process, stub, 0, MEM_RELEASE);
        return false;
    }

    HANDLE thread = CreateRemoteThread(process, nullptr, 0,
                                       reinterpret_cast<LPTHREAD_START_ROUTINE>(stub), nullptr, 0,
                                       nullptr);
    if (!thread) {
        error = L"cannot start the remote thread";
        log::write("loader: CreateRemoteThread failed: %s", log::error(GetLastError()));
        VirtualFreeEx(process, stub, 0, MEM_RELEASE);
        return false;
    }

    const DWORD waited = WaitForSingleObject(thread, 15000);
    GetExitCodeThread(thread, &result);
    CloseHandle(thread);
    VirtualFreeEx(process, stub, 0, MEM_RELEASE);

    last_error = 0;
    if (!ReadProcessMemory(process, reinterpret_cast<void*>(error_address), &last_error,
                           sizeof(last_error), nullptr))
        last_error = 0;

    log::write("loader: wait=0x%lX exit=0x%lX getlasterror=%lu (%s) path=%ls", waited, result,
               last_error, log::error(last_error), path);
    return true;
}

}

std::uintptr_t inject(HANDLE process, const wchar_t* dll, std::wstring& error) {
    log::write("loader: dll=%ls process=%p", dll, process);

    HMODULE local_kernel = GetModuleHandleW(L"kernel32.dll");
    const std::uintptr_t remote_kernel = module_base(process, L"kernel32.dll");
    log::write("loader: kernel32 local=%p remote=%p", local_kernel, remote_kernel);
    if (!local_kernel || !remote_kernel) {
        error = L"cannot find kernel32 in the target";
        log::write("loader: %ls", error.c_str());
        return 0;
    }

    const auto local_load = reinterpret_cast<std::uintptr_t>(
        GetProcAddress(local_kernel, "LoadLibraryW"));
    const auto local_error = reinterpret_cast<std::uintptr_t>(
        GetProcAddress(local_kernel, "GetLastError"));
    if (!local_load || !local_error) {
        error = L"cannot resolve LoadLibraryW/GetLastError";
        log::write("loader: %ls (%s)", error.c_str(), log::error(GetLastError()));
        return 0;
    }
    const auto remote_load =
        remote_kernel + (local_load - reinterpret_cast<std::uintptr_t>(local_kernel));
    const auto remote_error =
        remote_kernel + (local_error - reinterpret_cast<std::uintptr_t>(local_kernel));
    log::write("loader: LoadLibraryW local=0x%llX remote=0x%llX",
               static_cast<unsigned long long>(local_load),
               static_cast<unsigned long long>(remote_load));

    const SIZE_T path_bytes = (wcslen(dll) + 1) * sizeof(wchar_t);
    const SIZE_T total = path_bytes + sizeof(DWORD);
    auto* block = static_cast<std::uint8_t*>(
        VirtualAllocEx(process, nullptr, total, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE));
    if (!block) {
        error = L"cannot allocate memory in the target";
        log::write("loader: VirtualAllocEx failed: %s", log::error(GetLastError()));
        return 0;
    }
    const auto path_address = reinterpret_cast<std::uintptr_t>(block);
    const auto error_address = path_address + path_bytes;
    log::write("loader: path=%p error slot=%p", block,
               reinterpret_cast<void*>(error_address));

    if (!WriteProcessMemory(process, block, dll, path_bytes, nullptr)) {
        error = L"cannot write the DLL path into the target";
        log::write("loader: WriteProcessMemory failed: %s", log::error(GetLastError()));
        VirtualFreeEx(process, block, 0, MEM_RELEASE);
        return 0;
    }

    DWORD result = 0;
    DWORD last_error = 0;
    const bool called =
        call_load(process, dll, remote_load, remote_error, path_address, error_address, result,
                  last_error, error);
    VirtualFreeEx(process, block, 0, MEM_RELEASE);
    if (!called) return 0;

    const wchar_t* file = wcsrchr(dll, L'\\');
    file = file ? file + 1 : dll;
    const std::uintptr_t base = module_base(process, file);
    log::write("loader: %ls base=0x%llX", file, static_cast<unsigned long long>(base));
    if (!base) {
        if (last_error)
            error = L"LoadLibraryW refused with error " + std::to_wstring(last_error) +
                    L" (see inject.log)";
        else
            error = L"LoadLibraryW did not load the DLL";
        return 0;
    }
    return base;
}

}
