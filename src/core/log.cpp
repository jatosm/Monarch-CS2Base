#include "core/log.h"

#include <cstdarg>
#include <cstdio>
#include <cwchar>

namespace vsp::log {

namespace {

HMODULE g_module = nullptr;

}

void set_module(HMODULE module) { g_module = module; }

const wchar_t* file_path() {
    static wchar_t path[MAX_PATH]{};
    static bool ready = false;
    if (!ready) {
        wchar_t module[MAX_PATH]{};
        HMODULE self = g_module;
        if (!self)
            GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                                   GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                               reinterpret_cast<LPCWSTR>(&file_path), &self);

        if (self) GetModuleFileNameW(self, module, MAX_PATH);
        if (!module[0]) GetModuleFileNameW(nullptr, module, MAX_PATH);

        wcscpy_s(path, module);
        wchar_t* slash = wcsrchr(path, L'\\');
        if (slash) slash[1] = L'\0';
        wcscat_s(path, L"inject.log");

        HANDLE probe = CreateFileW(path, FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE,
                                   nullptr, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
        if (probe == INVALID_HANDLE_VALUE) {
            wchar_t temp[MAX_PATH]{};
            const DWORD length = GetTempPathW(MAX_PATH, temp);
            if (length && length < MAX_PATH) {
                wcscpy_s(path, temp);
                wcscat_s(path, L"monarch.log");
            }
        } else {
            CloseHandle(probe);
        }
        ready = true;
    }
    return path;
}

void write(const char* format, ...) {
    char message[1024]{};
    va_list args;
    va_start(args, format);
    vsnprintf(message, sizeof(message), format, args);
    va_end(args);

    SYSTEMTIME now{};
    GetLocalTime(&now);

    char line[1200]{};
    snprintf(line, sizeof(line), "[%02u:%02u:%02u.%03u][pid %lu][tid %lu] %s", now.wHour,
             now.wMinute, now.wSecond, now.wMilliseconds, GetCurrentProcessId(),
             GetCurrentThreadId(), message);

    HANDLE file = CreateFileW(file_path(), FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE,
                              nullptr, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return;
    DWORD written = 0;
    WriteFile(file, line, static_cast<DWORD>(strlen(line)), &written, nullptr);
    WriteFile(file, "\r\n", 2, &written, nullptr);
    CloseHandle(file);
}

const char* error(DWORD code) {
    static char buffer[512]{};
    DWORD length = FormatMessageA(FORMAT_MESSAGE_FROM_SYSTEM | FORMAT_MESSAGE_IGNORE_INSERTS,
                                  nullptr, code, 0, buffer, sizeof(buffer), nullptr);
    if (!length) {
        snprintf(buffer, sizeof(buffer), "error %lu", code);
        return buffer;
    }
    while (length && (buffer[length - 1] == '\r' || buffer[length - 1] == '\n'))
        buffer[--length] = '\0';
    return buffer;
}

}
