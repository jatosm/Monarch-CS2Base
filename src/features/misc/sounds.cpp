#include "features/misc/sounds.h"

#include <windows.h>
#include <mmsystem.h>

#pragma comment(lib, "winmm.lib")

#include <cmath>
#include <cstdint>
#include <vector>

namespace vsp::sounds {

namespace {

constexpr int sample_rate = 44100;
constexpr double pi = 3.14159265358979323846;

struct partial {
    double freq = 0.0;
    double amp = 0.0;
    double decay = 0.1;
    double delay = 0.0;
    double glide = 0.0;
};

std::vector<float> render(const std::vector<partial>& parts, double seconds, double attack) {
    const int samples = static_cast<int>(seconds * sample_rate);
    std::vector<float> out(static_cast<std::size_t>(samples), 0.0f);

    for (const partial& p : parts) {
        double phase = 0.0;
        for (int i = 0; i < samples; ++i) {
            const double t = static_cast<double>(i) / sample_rate;
            const double local = t - p.delay;
            if (local < 0.0) continue;

            const double span = seconds - p.delay;
            const double freq = p.glide > 0.0 && span > 0.0
                                    ? p.freq + (p.glide - p.freq) * (local / span)
                                    : p.freq;

            phase += 2.0 * pi * freq / sample_rate;
            const double envelope = (1.0 - std::exp(-local / attack)) * std::exp(-local / p.decay);
            out[static_cast<std::size_t>(i)] += static_cast<float>(p.amp * envelope * std::sin(phase));
        }
    }

    float peak = 0.0f;
    for (const float s : out) peak = s > 0.0f ? (s > peak ? s : peak) : (-s > peak ? -s : peak);
    if (peak > 0.0001f) {
        const float gain = 0.90f / peak;
        for (float& s : out) s *= gain;
    }
    return out;
}

void put_u16(std::vector<unsigned char>& out, std::uint16_t value) {
    out.push_back(static_cast<unsigned char>(value & 0xFFu));
    out.push_back(static_cast<unsigned char>((value >> 8) & 0xFFu));
}

void put_u32(std::vector<unsigned char>& out, std::uint32_t value) {
    out.push_back(static_cast<unsigned char>(value & 0xFFu));
    out.push_back(static_cast<unsigned char>((value >> 8) & 0xFFu));
    out.push_back(static_cast<unsigned char>((value >> 16) & 0xFFu));
    out.push_back(static_cast<unsigned char>((value >> 24) & 0xFFu));
}

std::vector<unsigned char> to_wav(const std::vector<float>& samples) {
    std::vector<unsigned char> out;
    out.reserve(samples.size() * 2 + 44);
    const std::uint32_t data_size = static_cast<std::uint32_t>(samples.size() * 2);

    out.insert(out.end(), { 'R', 'I', 'F', 'F' });
    put_u32(out, 36u + data_size);
    out.insert(out.end(), { 'W', 'A', 'V', 'E', 'f', 'm', 't', ' ' });
    put_u32(out, 16u);
    put_u16(out, 1u);
    put_u16(out, 1u);
    put_u32(out, static_cast<std::uint32_t>(sample_rate));
    put_u32(out, static_cast<std::uint32_t>(sample_rate * 2));
    put_u16(out, 2u);
    put_u16(out, 16u);
    out.insert(out.end(), { 'd', 'a', 't', 'a' });
    put_u32(out, data_size);

    for (const float s : samples) {
        const float clamped = s > 1.0f ? 1.0f : (s < -1.0f ? -1.0f : s);
        put_u16(out, static_cast<std::uint16_t>(static_cast<std::int16_t>(clamped * 32767.0f)));
    }
    return out;
}

std::vector<float> hit_sound(int choice) {
    switch (choice) {
    case 1:
        return render({ { 2637.0, 0.55, 0.011 }, { 1318.0, 0.28, 0.017 } }, 0.060, 0.0008);
    case 2:
        return render({ { 720.0, 0.65, 0.030, 0.0, 330.0 } }, 0.090, 0.0015);
    case 3:
        return render({ { 1760.0, 0.34, 0.050 }, { 2637.0, 0.22, 0.032 }, { 3520.0, 0.10, 0.020 } },
                      0.130, 0.0012);
    default:
        return render({ { 1046.0, 0.60, 0.038 } }, 0.100, 0.0018);
    }
}

std::vector<float> kill_sound(int choice) {
    switch (choice) {
    case 1:
        return render({ { 784.0, 0.46, 0.20 }, { 2163.0, 0.14, 0.12 }, { 4233.0, 0.06, 0.07 } },
                      0.500, 0.006);
    case 2:
        return render({ { 160.0, 0.60, 0.055, 0.0, 95.0 }, { 80.0, 0.30, 0.080 } }, 0.200, 0.002);
    case 3:
        return render({ { 1318.0, 0.50, 0.055 }, { 1318.0, 0.50, 0.055, 0.085 } }, 0.300, 0.002);
    default:
        return render({ { 1046.0, 0.50, 0.120 }, { 1568.0, 0.42, 0.140, 0.075 } }, 0.400, 0.004);
    }
}

const char* const hit_options[] = { "soft", "tick", "pop", "glass" };
const char* const kill_options[] = { "chime", "bell", "thud", "double" };

std::vector<unsigned char> g_hit_cache[4];
std::vector<unsigned char> g_kill_cache[4];
bool g_hit_built[4]{};
bool g_kill_built[4]{};

unsigned long long g_last_hit = 0;
unsigned long long g_last_kill = 0;

int clamp_choice(int value) {
    if (value < 0 || value >= name_count()) return 0;
    return value;
}

void play(const std::vector<unsigned char>& wav) {
    if (wav.empty()) return;

    PlaySoundA(reinterpret_cast<LPCSTR>(wav.data()), nullptr,
               SND_MEMORY | SND_ASYNC | SND_NODEFAULT);
}

}

settings& cfg() {
    static settings instance;
    return instance;
}

int name_count() { return 4; }

const char* const* hit_names() { return hit_options; }

const char* const* kill_names() { return kill_options; }

void play_hit() {
    settings& s = cfg();
    if (!s.hit) return;

    const unsigned long long now = GetTickCount64();
    if (now - g_last_hit < 25) return;
    g_last_hit = now;

    const int choice = clamp_choice(s.hit_choice);
    if (!g_hit_built[choice]) {
        g_hit_cache[choice] = to_wav(hit_sound(choice));
        g_hit_built[choice] = true;
    }
    play(g_hit_cache[choice]);
}

void play_kill() {
    settings& s = cfg();
    if (!s.kill) return;

    const unsigned long long now = GetTickCount64();
    if (now - g_last_kill < 90) return;
    g_last_kill = now;

    const int choice = clamp_choice(s.kill_choice);
    if (!g_kill_built[choice]) {
        g_kill_cache[choice] = to_wav(kill_sound(choice));
        g_kill_built[choice] = true;
    }
    play(g_kill_cache[choice]);
}

}
