#include "core/log.h"
#include "app/injector/loader.h"
#include "app/injector/process.h"

#include <shellapi.h>

#include <cstdio>
#include <cstdlib>
#include <string>

namespace {

std::string narrow(const std::wstring& text) {
    if (text.empty()) return {};
    const int length =
        WideCharToMultiByte(CP_UTF8, 0, text.c_str(), -1, nullptr, 0, nullptr, nullptr);
    std::string out(static_cast<std::size_t>(length ? length : 1), '\0');
    WideCharToMultiByte(CP_UTF8, 0, text.c_str(), -1, out.data(), length, nullptr, nullptr);
    return out;
}

void usage(const wchar_t* exe) {
    std::printf("usage: %s [--dll <path>] [--process <name>] [--pid <id>] [--no-elevate]\n",
                narrow(exe).c_str());
    std::printf("  defaults: --dll <injector dir>\\monarch.dll --process cs2.exe\n");
}

std::wstring directory_of(const wchar_t* exe) {
    std::wstring path(exe);
    const auto slash = path.find_last_of(L"\\/");
    return slash == std::wstring::npos ? std::wstring() : path.substr(0, slash + 1);
}

bool is_admin() {
    BOOL member = FALSE;
    SID_IDENTIFIER_AUTHORITY authority = SECURITY_NT_AUTHORITY;
    PSID administrators = nullptr;
    if (AllocateAndInitializeSid(&authority, 2, SECURITY_BUILTIN_DOMAIN_RID,
                                 DOMAIN_ALIAS_RID_ADMINS, 0, 0, 0, 0, 0, 0, &administrators)) {
        CheckTokenMembership(nullptr, administrators, &member);
        FreeSid(administrators);
    }
    return member != FALSE;
}

std::wstring quoted(const std::wstring& argument) {
    if (argument.find_first_of(L" \t\"") == std::wstring::npos) return argument;
    std::wstring out = L"\"";
    for (const wchar_t character : argument) {
        if (character == L'"') out += L'\\';
        out += character;
    }
    out += L'"';
    return out;
}

bool relaunch_as_admin(int argc, wchar_t** argv, const wchar_t* exe) {
    std::wstring parameters;
    for (int i = 1; i < argc; ++i) {
        if (!parameters.empty()) parameters += L' ';
        parameters += quoted(argv[i]);
    }
    const auto result = reinterpret_cast<INT_PTR>(ShellExecuteW(
        nullptr, L"runas", exe, parameters.c_str(), nullptr, SW_SHOWNORMAL));
    return result > 32;
}

}

int wmain(int argc, wchar_t** argv) {
    wchar_t module[MAX_PATH]{};
    GetModuleFileNameW(nullptr, module, MAX_PATH);

    bool elevate = true;
    for (int i = 1; i < argc; ++i) {
        if (std::wstring(argv[i]) == L"--no-elevate") elevate = false;
    }

    vsp::log::write("main: start pid=%lu elevated=%d", GetCurrentProcessId(), is_admin() ? 1 : 0);
    if (elevate && !is_admin()) {
        vsp::log::write("main: not elevated, requesting administrator rights");
        if (!relaunch_as_admin(argc, argv, module)) {
            vsp::log::write("main: elevation refused (%s)", vsp::log::error(GetLastError()));
            std::printf("administrator rights are required to inject\n");
            return 1;
        }
        vsp::log::write("main: elevated instance launched");
        return 0;
    }
    vsp::log::write("main: log file=%ls", vsp::log::file_path());

    std::wstring dll;
    std::wstring process = L"cs2.exe";
    DWORD pid = 0;

    for (int i = 1; i < argc; ++i) {
        const std::wstring arg = argv[i];
        if (arg == L"--dll" && i + 1 < argc) {
            dll = argv[++i];
        } else if (arg == L"--process" && i + 1 < argc) {
            process = argv[++i];
        } else if (arg == L"--pid" && i + 1 < argc) {
            pid = static_cast<DWORD>(wcstoul(argv[++i], nullptr, 10));
        } else if (arg == L"--no-elevate") {

        } else {
            usage(argv[0]);
            return 1;
        }
    }
    if (dll.empty()) dll = directory_of(module) + L"monarch.dll";

    if (GetFileAttributesW(dll.c_str()) == INVALID_FILE_ATTRIBUTES) {
        std::printf("dll not found: %s\n", narrow(dll).c_str());
        return 1;
    }

    vsp::log::write("main: dll=%ls process=%ls pid=%lu", dll.c_str(), process.c_str(), pid);

    vsp::inject::target target;
    const bool attached = pid ? target.attach(pid) : target.attach(process.c_str());
    if (!attached) {
        vsp::log::write("main: cannot open target (%s)", vsp::log::error(GetLastError()));
        std::printf("cannot open %s - is it running, and is this elevated?\n",
                    narrow(pid ? std::to_wstring(pid) : process).c_str());
        std::printf("log: %s\n", narrow(vsp::log::file_path()).c_str());
        return 2;
    }
    std::printf("target pid %lu\n", target.pid());

    std::wstring error;
    const std::uintptr_t base = vsp::inject::inject(target.handle(), dll.c_str(), error);
    if (!base) {
        vsp::log::write("main: inject failed: %ls", error.c_str());
        std::printf("inject failed: %s\n", narrow(error).c_str());
        std::printf("hint: CS2 blocks loader-based DLL loads under VAC. Launch it with\n");
        std::printf("      -insecure to test, or inject with a manual mapper.\n");
        std::printf("log: %s\n", narrow(vsp::log::file_path()).c_str());
        return 3;
    }

    vsp::log::write("main: injected at 0x%llX", static_cast<unsigned long long>(base));
    std::printf("injected %s at 0x%llX\n", narrow(dll).c_str(),
                static_cast<unsigned long long>(base));
    std::printf("log: %s\n", narrow(vsp::log::file_path()).c_str());
    return 0;
}
