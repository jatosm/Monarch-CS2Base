#include "features/skins/vpk.h"
#include "core/log.h"

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <vector>

namespace vsp::skins::vpk {

namespace {

bool lz4_block(const std::uint8_t* src, std::size_t src_size, std::uint8_t* dst,
               std::size_t dst_size) {
    const std::uint8_t* ip = src;
    const std::uint8_t* const iend = src + src_size;
    std::uint8_t* op = dst;
    std::uint8_t* const oend = dst + dst_size;

    while (ip < iend) {
        const std::uint32_t token = *ip++;
        std::size_t literals = token >> 4;
        if (literals == 15) {
            std::uint8_t extra = 0;
            do {
                if (ip >= iend) return false;
                extra = *ip++;
                literals += extra;
            } while (extra == 255);
        }
        if (ip + literals > iend || op + literals > oend) return false;
        std::memcpy(op, ip, literals);
        op += literals;
        ip += literals;

        if (ip >= iend) break;
        if (ip + 2 > iend) return false;
        const std::uint32_t offset =
            static_cast<std::uint32_t>(ip[0]) | (static_cast<std::uint32_t>(ip[1]) << 8);
        ip += 2;
        if (offset == 0 || static_cast<std::size_t>(op - dst) < offset) return false;

        std::size_t match = token & 0x0F;
        if (match == 15) {
            std::uint8_t extra = 0;
            do {
                if (ip >= iend) return false;
                extra = *ip++;
                match += extra;
            } while (extra == 255);
        }
        match += 4;
        if (op + match > oend) return false;
        const std::uint8_t* mp = op - offset;
        for (std::size_t i = 0; i < match; ++i) op[i] = mp[i];
        op += match;
    }
    return op == oend;
}

void decode_bc3(const std::uint8_t* src, int width, int height, std::uint8_t* rgba) {
    const int blocks_x = (width + 3) / 4;
    const int blocks_y = (height + 3) / 4;

    for (int by = 0; by < blocks_y; ++by) {
        for (int bx = 0; bx < blocks_x; ++bx) {
            const std::uint8_t* block = src + (static_cast<std::size_t>(by) * blocks_x + bx) * 16;

            std::uint8_t alpha[8]{};
            alpha[0] = block[0];
            alpha[1] = block[1];
            if (alpha[0] > alpha[1]) {
                alpha[1] = static_cast<std::uint8_t>((6 * block[0] + block[1]) / 7);
                for (int i = 1; i <= 5; ++i)
                    alpha[i + 1] =
                        static_cast<std::uint8_t>(((7 - i) * block[0] + i * block[1]) / 7);
                alpha[7] = 255;
            } else {
                alpha[1] = static_cast<std::uint8_t>((4 * block[0] + block[1]) / 5);
                for (int i = 1; i <= 3; ++i)
                    alpha[i + 1] =
                        static_cast<std::uint8_t>(((5 - i) * block[0] + i * block[1]) / 5);
                alpha[6] = 0;
                alpha[7] = 255;
            }

            const std::uint16_t c0 =
                static_cast<std::uint16_t>(block[8] | (block[9] << 8));
            const std::uint16_t c1 =
                static_cast<std::uint16_t>(block[10] | (block[11] << 8));
            std::uint8_t colors[4][3]{};
            const auto expand = [](std::uint16_t c, std::uint8_t* out) {
                out[0] = static_cast<std::uint8_t>(((c >> 11) & 0x1F) * 255 / 31);
                out[1] = static_cast<std::uint8_t>(((c >> 5) & 0x3F) * 255 / 63);
                out[2] = static_cast<std::uint8_t>((c & 0x1F) * 255 / 31);
            };
            expand(c0, colors[0]);
            expand(c1, colors[1]);
            if (c0 > c1) {
                for (int i = 0; i < 3; ++i) {
                    colors[2][i] =
                        static_cast<std::uint8_t>((2 * colors[0][i] + colors[1][i]) / 3);
                    colors[3][i] =
                        static_cast<std::uint8_t>((colors[0][i] + 2 * colors[1][i]) / 3);
                }
            } else {
                for (int i = 0; i < 3; ++i) {
                    colors[2][i] =
                        static_cast<std::uint8_t>((colors[0][i] + colors[1][i]) / 2);
                    colors[3][i] = 0;
                }
            }

            std::uint64_t color_indices = 0;
            for (int i = 0; i < 6; ++i)
                color_indices |= static_cast<std::uint64_t>(block[12 + i]) << (8 * i);
            std::uint64_t alpha_indices = 0;
            for (int i = 0; i < 6; ++i)
                alpha_indices |= static_cast<std::uint64_t>(block[2 + i]) << (8 * i);

            for (int y = 0; y < 4; ++y) {
                for (int x = 0; x < 4; ++x) {
                    const int px = bx * 4 + x;
                    const int py = by * 4 + y;
                    if (px >= width || py >= height) continue;
                    const int index = static_cast<int>((color_indices >> (2 * (y * 4 + x))) & 3);
                    const int alpha_index =
                        static_cast<int>((alpha_indices >> (3 * (y * 4 + x))) & 7);
                    std::uint8_t* out = rgba + (static_cast<std::size_t>(py) * width + px) * 4;
                    out[0] = colors[index][0];
                    out[1] = colors[index][1];
                    out[2] = colors[index][2];
                    out[3] = alpha[alpha_index];
                }
            }
        }
    }
}

std::uint32_t read_u32(const std::uint8_t* data) {
    std::uint32_t value = 0;
    std::memcpy(&value, data, 4);
    return value;
}

std::uint16_t read_u16(const std::uint8_t* data) {
    std::uint16_t value = 0;
    std::memcpy(&value, data, 2);
    return value;
}

}

bool preview(const std::string& path, std::vector<std::uint8_t>& rgba, int& width, int& height) {
    rgba.clear();
    width = height = 0;

    std::vector<std::uint8_t> raw;
    if (!read(path, raw) || raw.size() < 64) {
        static bool logged_read = false;
        if (!logged_read) {
            logged_read = true;
            log::write("vpk decode: read failed path=%s size=%zu", path.c_str(), raw.size());
        }
        return false;
    }

    const std::uint32_t block_count = read_u32(raw.data() + 12);
    if (block_count == 0 || block_count > 64) {
        static bool logged_blocks = false;
        if (!logged_blocks) {
            logged_blocks = true;
            log::write("vpk decode: block_count=%u path=%s size=%zu", block_count,
                       path.c_str(), raw.size());
        }
        return false;
    }

    std::size_t data_offset = 0;
    std::size_t data_size = 0;
    for (std::uint32_t i = 0; i < block_count; ++i) {
        const std::size_t pos = 16 + i * 12;
        if (pos + 12 > raw.size()) return false;
        const std::uint32_t relative = read_u32(raw.data() + pos + 4);
        const std::uint32_t size = read_u32(raw.data() + pos + 8);
        if (std::memcmp(raw.data() + pos, "DATA", 4) == 0) {
            data_offset = pos + 4 + relative;
            data_size = size;
        }
    }
    if (!data_offset || data_offset + data_size > raw.size() || data_size < 32) {
        static bool logged_data = false;
        if (!logged_data) {
            logged_data = true;
            log::write("vpk decode: DATA block bad offset=%zu size=%zu raw=%zu path=%s",
                       data_offset, data_size, raw.size(), path.c_str());
        }
        return false;
    }

    const int w = read_u16(raw.data() + data_offset + 20);
    const int h = read_u16(raw.data() + data_offset + 22);
    const std::uint8_t format = raw[data_offset + 26];
    const std::uint8_t mips = raw[data_offset + 27];
    if (w <= 0 || h <= 0 || mips == 0 || mips > 16) return false;
    if (format != 2 && format != 28) {
        static bool logged = false;
        if (!logged) {
            logged = true;
            log::write("vpk decode: unsupported format=%u w=%d h=%d mips=%d", format, w, h, mips);
        }
        return false;
    }

    const std::size_t data_end = data_offset + data_size;
    if (data_end < static_cast<std::size_t>(mips) * 4) return false;

    std::vector<std::uint32_t> compressed(mips);
    for (int i = 0; i < mips; ++i)
        compressed[i] = read_u32(raw.data() + data_end - (mips - i) * 4);

    std::size_t cursor = data_end;
    std::vector<std::uint8_t> mip0;
    for (int i = mips - 1; i >= 0; --i) {
        const int mw = std::max(1, w >> i);
        const int mh = std::max(1, h >> i);
        std::size_t expected = 0;
        if (format == 28)
            expected = static_cast<std::size_t>(mw) * mh * 4;
        else
            expected = static_cast<std::size_t>((mw + 3) / 4) * ((mh + 3) / 4) * 16;

        if (cursor + compressed[i] > raw.size()) return false;
        std::vector<std::uint8_t> out(expected);
        if (compressed[i] == expected) {
            std::memcpy(out.data(), raw.data() + cursor, expected);
        } else if (!lz4_block(raw.data() + cursor, compressed[i], out.data(), expected)) {
            return false;
        }
        cursor += compressed[i];
        if (i == 0) mip0 = std::move(out);
    }
    if (mip0.empty()) return false;

    width = w;
    height = h;
    rgba.resize(static_cast<std::size_t>(w) * h * 4);
    if (format == 28) {
        for (std::size_t i = 0; i < rgba.size(); i += 4) {
            rgba[i + 0] = mip0[i + 2];
            rgba[i + 1] = mip0[i + 1];
            rgba[i + 2] = mip0[i + 0];
            rgba[i + 3] = mip0[i + 3];
        }
    } else {
        decode_bc3(mip0.data(), w, h, rgba.data());
    }
    return true;
}

}
