#include "core/detour.h"
#include "core/log.h"

#include <windows.h>

#include <cstdint>
#include <cstring>

namespace vsp::detour {

namespace {

constexpr std::size_t k_patch_size = 5;

struct decode_result {
    int length = 0;
    bool relative = false;
    int disp_offset = -1;
};

decode_result decode(const unsigned char* code, int max) {
    decode_result out;
    int i = 0;

    bool operand16 = false;
    bool address32 = false;
    while (i < max && (code[i] == 0x66 || code[i] == 0x67 || code[i] == 0xF2 ||
                       code[i] == 0xF3 || code[i] == 0x2E || code[i] == 0x3E ||
                       code[i] == 0x26 || code[i] == 0x36 || code[i] == 0x64 ||
                       code[i] == 0x65)) {
        if (code[i] == 0x66) operand16 = true;
        if (code[i] == 0x67) address32 = true;
        ++i;
    }

    bool rex_w = false;
    if (i < max && (code[i] & 0xF0) == 0x40) {
        rex_w = (code[i] & 0x08) != 0;
        ++i;
    }

    if (i >= max) return out;
    const unsigned char opcode = code[i++];

    auto modrm_extra = [&](bool has_imm, int imm_size) -> bool {
        if (i >= max) return false;
        const unsigned char modrm = code[i++];
        const int mod = modrm >> 6;
        const int rm = modrm & 7;

        if (address32) return false;

        if (mod != 3) {
            if (rm == 4) {
                if (i >= max) return false;
                const unsigned char sib = code[i++];
                if (mod == 0 && (sib & 7) == 5) {
                    out.relative = true;
                    out.disp_offset = i;
                    i += 4;
                }
            } else if (mod == 0 && rm == 5) {
                out.relative = true;
                out.disp_offset = i;
                i += 4;
            }
        }

        if (mod == 1) i += 1;
        else if (mod == 2) i += 4;

        if (has_imm) i += imm_size;
        return true;
    };

    switch (opcode) {
    case 0x50: case 0x51: case 0x52: case 0x53:
    case 0x54: case 0x55: case 0x56: case 0x57:
    case 0x58: case 0x59: case 0x5A: case 0x5B:
    case 0x5C: case 0x5D: case 0x5E: case 0x5F:
    case 0x90: case 0x98: case 0x99: case 0xC3: case 0xCC:
        break;

    case 0xE8: case 0xE9:
        out.relative = true;
        out.disp_offset = i;
        i += 4;
        break;
    case 0xEB: case 0x74: case 0x75: case 0x7C: case 0x7D: case 0x7E: case 0x7F:
        out.relative = true;
        i += 1;
        break;
    case 0x0F: {
        if (i >= max) return out;
        const unsigned char second = code[i++];
        if (second >= 0x80 && second <= 0x8F) {
            out.relative = true;
            out.disp_offset = i;
            i += 4;
        } else if (second == 0xB6 || second == 0xB7 || second == 0xBE || second == 0xBF) {
            if (!modrm_extra(false, 0)) return out;
        } else if (second == 0x1F) {
            if (!modrm_extra(false, 0)) return out;
        } else {
            return out;
        }
        break;
    }

    case 0x80: case 0x83:
        if (!modrm_extra(true, 1)) return out;
        break;
    case 0x81:
        if (!modrm_extra(true, 4)) return out;
        break;
    case 0xC6:
        if (!modrm_extra(true, 1)) return out;
        break;
    case 0xC7:
        if (!modrm_extra(true, 4)) return out;
        break;

    case 0x85: case 0x89: case 0x8B: case 0x8D: case 0x31: case 0x33:
    case 0x39: case 0x3B: case 0x01: case 0x03: case 0x21: case 0x23:
    case 0x29: case 0x2B:
        if (!modrm_extra(false, 0)) return out;
        break;

    case 0x88: case 0x8A:
        if (!modrm_extra(false, 0)) return out;
        break;

    case 0xB8: case 0xB9: case 0xBA: case 0xBB:
    case 0xBC: case 0xBD: case 0xBE: case 0xBF:
        i += rex_w ? 8 : 4;
        break;

    case 0x68:
        i += 4;
        break;
    case 0x6A:
        i += 1;
        break;

    case 0xF7:
        if (!modrm_extra(false, 0)) return out;
        break;

    default:
        return out;
    }

    if (i > max) return out;
    out.length = i;
    return out;
}

void* allocate_near(void* target, std::size_t size) {
    SYSTEM_INFO info{};
    GetSystemInfo(&info);

    auto address = reinterpret_cast<std::uintptr_t>(target);
    const std::uintptr_t granularity = info.dwAllocationGranularity ? info.dwAllocationGranularity
                                                                  : 0x10000;
    const std::uintptr_t low = address > 0x7FFF0000ull ? address - 0x7FFF0000ull : 0x10000ull;
    const std::uintptr_t high = address + 0x7FFF0000ull;

    for (std::uintptr_t step = 0; step < 0x40000000ull; step += granularity) {
        const std::uintptr_t up = address + step;
        if (up < high) {
            if (void* block = VirtualAlloc(reinterpret_cast<void*>(up), size,
                                           MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE)) {
                return block;
            }
        }
        if (address > step) {
            const std::uintptr_t down = address - step;
            if (down > low) {
                if (void* block = VirtualAlloc(reinterpret_cast<void*>(down), size,
                                               MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE)) {
                    return block;
                }
            }
        }
    }
    return nullptr;
}

void write_rel32_jump(void* at, void* destination) {
    auto* bytes = static_cast<std::uint8_t*>(at);
    bytes[0] = 0xE9;
    const auto relative = reinterpret_cast<std::intptr_t>(destination) -
                          reinterpret_cast<std::intptr_t>(static_cast<std::uint8_t*>(at) + 5);
    const auto value = static_cast<std::int32_t>(relative);
    std::memcpy(bytes + 1, &value, sizeof(value));
}

}

std::size_t last_length() { return 0; }

bool install(void* target, void* hook, void** original) {
    if (!target || !hook || !original) return false;

    auto* code = static_cast<unsigned char*>(target);

    int stolen = 0;
    bool rel8 = false;
    struct fixup {
        int offset;
        int disp_offset;
        int length;
    };
    fixup fixups[16]{};
    int fixup_count = 0;

    while (stolen < static_cast<int>(k_patch_size)) {
        const decode_result step = decode(code + stolen, 16);
        if (step.length <= 0) {
            log::write("detour: cannot decode %p prologue at +%d", target, stolen);
            return false;
        }
        if (step.relative) {
            if (step.disp_offset < 0) rel8 = true;
            else if (fixup_count < 16) fixups[fixup_count++] = { stolen, step.disp_offset, step.length };
        }
        stolen += step.length;
    }

    if (rel8) {
        log::write("detour: %p prologue starts with an 8-bit relative branch, refusing", target);
        return false;
    }

    auto* trampoline = static_cast<unsigned char*>(allocate_near(target, 96));
    if (!trampoline) {
        log::write("detour: no trampoline memory within 2 GB of %p", target);
        return false;
    }

    std::memcpy(trampoline, code, static_cast<std::size_t>(stolen));

    for (int i = 0; i < fixup_count; ++i) {
        const fixup& f = fixups[i];
        std::int32_t displacement = 0;
        std::memcpy(&displacement, code + f.offset + f.disp_offset, sizeof(displacement));
        const std::uintptr_t destination = reinterpret_cast<std::uintptr_t>(code) +
                                           static_cast<std::uintptr_t>(f.offset + f.length) +
                                           static_cast<std::intptr_t>(displacement);
        const auto moved = static_cast<std::int32_t>(
            static_cast<std::intptr_t>(destination) -
            static_cast<std::intptr_t>(reinterpret_cast<std::uintptr_t>(trampoline) +
                                       static_cast<std::uintptr_t>(f.offset + f.length)));
        std::memcpy(trampoline + f.offset + f.disp_offset, &moved, sizeof(moved));
    }

    write_rel32_jump(trampoline + stolen, code + stolen);
    FlushInstructionCache(GetCurrentProcess(), trampoline, static_cast<SIZE_T>(stolen) + 5);

    void* jump_target = hook;
    void* relay = nullptr;
    {
        const auto to_hook = reinterpret_cast<std::intptr_t>(hook) -
                             reinterpret_cast<std::intptr_t>(code + k_patch_size);
        if (to_hook > INT32_MAX || to_hook < INT32_MIN) {
            relay = allocate_near(target, 32);
            if (!relay) {
                log::write("detour: %p is out of rel32 range and no relay memory was found",
                           target);
                VirtualFree(trampoline, 0, MEM_RELEASE);
                return false;
            }
            auto* stub = static_cast<unsigned char*>(relay);
            stub[0] = 0xFF;
            stub[1] = 0x25;
            const std::uint32_t zero = 0;
            std::memcpy(stub + 2, &zero, sizeof(zero));
            const std::uint64_t destination = static_cast<std::uint64_t>(
                reinterpret_cast<std::uintptr_t>(hook));
            std::memcpy(stub + 6, &destination, sizeof(destination));
            FlushInstructionCache(GetCurrentProcess(), relay, 14);
            jump_target = relay;
        }
    }

    unsigned char patch[k_patch_size]{};
    patch[0] = 0xE9;
    const auto to_hook = reinterpret_cast<std::intptr_t>(jump_target) -
                         reinterpret_cast<std::intptr_t>(code + k_patch_size);
    const auto hook_disp = static_cast<std::int32_t>(to_hook);
    std::memcpy(patch + 1, &hook_disp, sizeof(hook_disp));

    DWORD protection = 0;
    if (!VirtualProtect(target, static_cast<SIZE_T>(stolen), PAGE_EXECUTE_READWRITE, &protection)) {
        log::write("detour: VirtualProtect failed: %lu", GetLastError());
        VirtualFree(trampoline, 0, MEM_RELEASE);
        return false;
    }

    std::memcpy(target, patch, k_patch_size);
    if (stolen > static_cast<int>(k_patch_size)) {
        std::memset(static_cast<unsigned char*>(target) + k_patch_size, 0x90,
                    static_cast<std::size_t>(stolen) - k_patch_size);
    }

    DWORD ignored = 0;
    VirtualProtect(target, static_cast<SIZE_T>(stolen), protection, &ignored);
    FlushInstructionCache(GetCurrentProcess(), target, static_cast<SIZE_T>(stolen));

    *original = trampoline;
    if (relay)
        log::write("detour: hooked %p -> %p via relay %p (stole %d bytes, trampoline %p)", target,
                   hook, relay, stolen, trampoline);
    else
        log::write("detour: hooked %p -> %p (stole %d bytes, trampoline %p)", target, hook, stolen,
                   trampoline);
    return true;
}

}
