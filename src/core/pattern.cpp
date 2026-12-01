#include "core/pattern.h"
#include "core/log.h"

#include <windows.h>

#include <cstring>
#include <string>
#include <vector>

namespace vsp::pattern {

namespace {

struct parsed_signature {
    std::vector<unsigned char> bytes;
    std::vector<unsigned char> mask;
    bool valid = false;

    int op = 0;
    std::size_t op_offset = 0;
    long post_offset = 0;
    bool deref_final = false;
};

parsed_signature parse(const char* text) {
    parsed_signature out;

    const char* p = text;
    while (*p) {
        while (*p == ' ') ++p;
        if (!*p) break;

        if (*p == '*') {
            out.op = 1;
            out.op_offset = out.bytes.size();
            ++p;
            continue;
        }
        if (*p == '>') {
            out.op = 2;
            out.op_offset = out.bytes.size();
            ++p;
            continue;
        }
        if (*p == '^') {
            out.op = 3;
            out.op_offset = out.bytes.size();
            ++p;
            continue;
        }
        if (*p == '~') {
            out.deref_final = true;
            ++p;
            continue;
        }
        if (*p == '+' || *p == '-') {
            const bool negative = (*p == '-');
            ++p;
            long value = 0;
            auto nibble = [](char c) -> int {
                if (c >= '0' && c <= '9') return c - '0';
                if (c >= 'a' && c <= 'f') return c - 'a' + 10;
                if (c >= 'A' && c <= 'F') return c - 'A' + 10;
                return -1;
            };
            while (*p) {
                const int h = nibble(*p);
                if (h < 0) break;
                value = (value << 4) | h;
                ++p;
            }
            out.post_offset = negative ? -value : value;
            continue;
        }

        if (p[0] == '?' && (p[1] == '?' || p[1] == ' ' || p[1] == '\0')) {
            out.bytes.push_back(0);
            out.mask.push_back(0);
            p += (p[1] == '?') ? 2 : 1;
        } else {
            auto nibble = [](char c) -> int {
                if (c >= '0' && c <= '9') return c - '0';
                if (c >= 'a' && c <= 'f') return c - 'a' + 10;
                if (c >= 'A' && c <= 'F') return c - 'A' + 10;
                return -1;
            };
            const int hi = nibble(p[0]);
            const int lo = nibble(p[1]);
            if (hi < 0 || lo < 0) return out;
            out.bytes.push_back(static_cast<unsigned char>((hi << 4) | lo));
            out.mask.push_back(1);
            p += 2;
        }
    }

    out.valid = out.bytes.size() >= 4;
    return out;
}

}

std::uintptr_t module_base(const char* module) {
    const HMODULE handle = GetModuleHandleA(module);
    return reinterpret_cast<std::uintptr_t>(handle);
}

std::uintptr_t find(const char* module, const char* signature) {
    return find_from(0, module, signature);
}

std::uintptr_t find_from(std::uintptr_t start, const char* module, const char* signature) {

    std::string module_name = module ? module : "";
    std::string signature_text = signature ? signature : "";
    if (const std::size_t colon = signature_text.find(':'); colon != std::string::npos) {
        module_name = signature_text.substr(0, colon);
        signature_text = signature_text.substr(colon + 1);
    }
    const char* raw_module = module_name.c_str();

    const std::uintptr_t base = module_base(raw_module);
    if (!base) {
        log::write("pattern: module %s not loaded", raw_module);
        return 0;
    }

    const parsed_signature sig = parse(signature_text.c_str());
    if (!sig.valid) {
        log::write("pattern: bad signature \"%s\"", signature_text.c_str());
        return 0;
    }

    const auto* dos = reinterpret_cast<const IMAGE_DOS_HEADER*>(base);
    const auto* nt = reinterpret_cast<const IMAGE_NT_HEADERS*>(base + dos->e_lfanew);
    const std::size_t size = nt->OptionalHeader.SizeOfImage;

    const unsigned char* begin = reinterpret_cast<const unsigned char*>(base);
    const unsigned char* first = begin;
    if (start > base && start < base + size) first = reinterpret_cast<const unsigned char*>(start);
    const unsigned char* last = begin + size - sig.bytes.size();

    for (const unsigned char* at = first; at <= last; ++at) {
        bool ok = true;
        for (std::size_t i = 0; i < sig.bytes.size(); ++i) {
            if (sig.mask[i] && at[i] != sig.bytes[i]) {
                ok = false;
                break;
            }
        }
        if (!ok) continue;

        std::uintptr_t result = reinterpret_cast<std::uintptr_t>(at);

        if (sig.op == 1) {

            const std::uintptr_t operand = result + sig.op_offset;
            std::int32_t rel = 0;
            std::memcpy(&rel, reinterpret_cast<const void*>(operand), sizeof(rel));
            result = operand + 4 + static_cast<std::uintptr_t>(static_cast<std::ptrdiff_t>(rel));
        } else if (sig.op == 2) {

            const std::uintptr_t operand = result + sig.op_offset + 1;
            std::int32_t rel = 0;
            std::memcpy(&rel, reinterpret_cast<const void*>(operand), sizeof(rel));
            result = operand + 4 + static_cast<std::uintptr_t>(static_cast<std::ptrdiff_t>(rel));
        } else if (sig.op == 3) {

            std::uintptr_t ptr = 0;
            std::memcpy(&ptr, reinterpret_cast<const void*>(result + sig.op_offset), sizeof(ptr));
            result = ptr;
        }

        result = static_cast<std::uintptr_t>(static_cast<std::ptrdiff_t>(result) + sig.post_offset);

        if (sig.deref_final) {
            std::uintptr_t value = 0;
            std::memcpy(&value, reinterpret_cast<const void*>(result), sizeof(value));
            result = value;
        }

        return result;
    }

    log::write("pattern: not found in %s: %s", raw_module, signature_text.c_str());
    return 0;
}

}
