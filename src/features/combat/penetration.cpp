#include "features/combat/penetration.h"

#include "core/addresses.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"

#include <windows.h>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <cstdint>

namespace vsp::combat::penetration {

namespace {

using vec3 = visuals::vec3;

struct filter {
    std::uintptr_t vtable;
    std::uintptr_t mask;
    std::int64_t v1[2];
    int skip_handles[4];
    std::int16_t collisions[2];
    std::int16_t v2;
    std::uint8_t layer;
    std::uint8_t flags;
    std::uint8_t v5;
    std::uint8_t v6;
    std::byte pad0[0x6];
    char v7;
};

struct trace_array_element {
    std::byte pad0[0x38];
};

struct trace_data {
    int unknown1;
    float unknown2{ 52.0f };
    void* array_pointer;
    int unknown3{ 128 };
    int unknown4{ static_cast<int>(0x80000000) };
    trace_array_element elements[0x80];
    std::byte pad0[0x8];
    int num_hits;
    int unknown5;
    void* hit_array_pointer;
    int hit_capacity{ 8 };
    int hit_flags{ static_cast<int>(0x80000000) };
    std::byte hit_elements[0xc0];
    vec3 start;
    vec3 direction;
    float fraction{ 1.0f };
    bool unknown6;
    std::byte pad1[0x4b];
};

static_assert(offsetof(trace_data, elements) == 0x18);
static_assert(offsetof(trace_data, num_hits) == 0x1c20);
static_assert(offsetof(trace_data, hit_array_pointer) == 0x1c28);
static_assert(offsetof(trace_data, start) == 0x1cf8);
static_assert(sizeof(trace_data) == 0x1d60);

struct bullet_record {
    float enter_fraction;
    float exit_fraction;
    float damage_applied;
    int team_at_contact;
    std::uint16_t enter_contact_ix;
    std::uint16_t exit_contact_ix;
    std::uint8_t can_penetrate;
    std::uint8_t pad[3];
};

constexpr std::uintptr_t vdata_damage = 0x820;
constexpr std::uintptr_t vdata_penetration = 0x82C;
constexpr std::uintptr_t vdata_range = 0x830;
constexpr std::uintptr_t vdata_range_modifier = 0x834;

using filter_init_fn = void(__fastcall*)(filter*, std::uintptr_t, std::uintptr_t, std::uint8_t, int);
using trace_setup_fn = void(__fastcall*)(trace_data*, const vec3&, const vec3&, const filter&, int,
                                         bool);
using bullet_trace_fn = void(__fastcall*)(trace_data*, float, float, float, int, int,
                                          std::uintptr_t);

filter_init_fn g_filter_init = nullptr;
trace_setup_fn g_trace_setup = nullptr;
bullet_trace_fn g_bullet_trace = nullptr;

bool g_ready = false;
bool g_attempted = false;

enum class state { unavailable, penetrable, blocked };
state g_state = state::unavailable;

std::uintptr_t entity_at(std::uintptr_t system, int index) {
    if (!system || index <= 0) return 0;
    const std::uintptr_t chunk = visuals::rd<std::uintptr_t>(system + 0x10 + 8 * (index >> 9));
    if (!chunk) return 0;
    const std::uintptr_t identity = chunk + 0x70 * (index & 0x1FF);
    return visuals::rd<std::uintptr_t>(identity);
}

std::uintptr_t entity_from_handle(std::uintptr_t system, std::uint32_t handle) {
    if (!handle || handle == 0xFFFFFFFF) return 0;
    return entity_at(system, static_cast<int>(handle & 0x7FFF));
}

state probe() {
    const std::uintptr_t base = pattern::module_base("client.dll");
    if (!base) return state::unavailable;

    const std::uintptr_t pawn = visuals::rd<std::uintptr_t>(base + off::client::playerpawn);
    if (!pawn) return state::unavailable;
    if (visuals::rd<int>(pawn + off::entity::health) <= 0) return state::unavailable;

    const int team = visuals::rd<int>(pawn + off::entity::team);
    if (team < 2) return state::unavailable;

    const std::uintptr_t services = visuals::rd<std::uintptr_t>(pawn + off::pawn::weaponservices);
    if (!services) return state::unavailable;

    const std::uintptr_t system = visuals::rd<std::uintptr_t>(base + off::client::entitylist);
    const std::uintptr_t weapon = entity_from_handle(
        system, visuals::rd<std::uint32_t>(services + off::weaponservices::activeweapon));
    if (!weapon) return state::unavailable;

    const std::uintptr_t vdata = visuals::rd<std::uintptr_t>(weapon + off::entity::subclassid + 0x8);
    if (!vdata) return state::unavailable;

    const int damage = visuals::rd<int>(vdata + vdata_damage);
    const float penetration = visuals::rd<float>(vdata + vdata_penetration);
    const float range = visuals::rd<float>(vdata + vdata_range);
    const float range_modifier = visuals::rd<float>(vdata + vdata_range_modifier);
    if (damage <= 0 || damage > 500) return state::unavailable;
    if (!(penetration > 0.f) || penetration > 10.f) return state::unavailable;
    if (!(range > 0.f) || range > 10000.f) return state::unavailable;

    const std::uintptr_t scene = visuals::rd<std::uintptr_t>(pawn + off::entity::gamescenenode);
    if (!scene) return state::unavailable;

    const vec3 origin = visuals::rd<vec3>(scene + off::scene::origin);
    const vec3 view = visuals::rd<vec3>(pawn + off::entity::viewoffset);
    const vec3 start{ origin.x + view.x, origin.y + view.y, origin.z + view.z };
    if (!std::isfinite(start.x) || !std::isfinite(start.y) || !std::isfinite(start.z))
        return state::unavailable;

    const vec3 angles = visuals::rd<vec3>(base + off::client::viewangles);
    if (!std::isfinite(angles.x) || !std::isfinite(angles.y)) return state::unavailable;

    constexpr float deg_to_rad = 3.14159265358979323846f / 180.f;
    const float pitch = angles.x * deg_to_rad;
    const float yaw = angles.y * deg_to_rad;
    const float sin_pitch = std::sin(pitch);
    const float cos_pitch = std::cos(pitch);
    const vec3 direction{ cos_pitch * std::cos(yaw), cos_pitch * std::sin(yaw), -sin_pitch };
    const vec3 delta{ direction.x * range, direction.y * range, direction.z * range };

    filter trace_filter{};
    g_filter_init(&trace_filter, pawn, 0x1c300b, 3, 15);

    thread_local trace_data storage{};
    trace_data* trace = &storage;
    *trace = trace_data{};
    trace->array_pointer = &trace->elements;
    trace->hit_array_pointer = &trace->hit_elements;

    g_trace_setup(trace, start, delta, trace_filter, 4, true);
    const int hits = trace->num_hits;
    if (hits <= 0) return state::blocked;

    const auto hit_array = reinterpret_cast<std::uintptr_t>(trace->hit_array_pointer);
    g_bullet_trace(trace, static_cast<float>(damage), penetration, range_modifier, 4, team, 0);

    const int count = std::min(hits, 8);
    for (int i = 0; i < count; ++i) {
        const auto* hit =
            reinterpret_cast<const bullet_record*>(hit_array + i * sizeof(bullet_record));
        if (hit->damage_applied <= 0.f) break;

        if ((hit->can_penetrate & 1) != 0) {
            if (hit->exit_fraction == 1.f) break;
            return state::penetrable;
        }
    }

    return state::blocked;
}

ImU32 fade(ImU32 colour, float amount) {
    if (amount < 0.f) amount = 0.f;
    if (amount > 1.f) amount = 1.f;
    const int alpha = static_cast<int>(static_cast<float>((colour >> 24) & 0xFF) * amount);
    return (colour & 0x00FFFFFFu) | (static_cast<ImU32>(alpha) << 24);
}

void draw(ImDrawList* list, const ImVec2& display) {
    const settings& s = cfg();
    const bool can = g_state == state::penetrable;
    const ImU32 colour = can ? s.can_colour : s.blocked_colour;
    const ImU32 soft = fade(colour, 0.35f);

    const float time = static_cast<float>(ImGui::GetTime());
    const float angle = s.spin * 0.017453292f * time;

    const float wave =
        0.5f - 0.5f * std::cos(time * 6.2831853f * std::max(0.05f, s.burst_speed));
    const float open = std::clamp(s.burst, 0.0f, 1.0f) * wave;
    const float thickness = std::clamp(s.thickness, 0.5f, 4.0f);
    const float size = std::clamp(s.length, 2.0f, 24.0f);

    const ImVec2 centre{ std::floor(display.x * 0.5f), std::floor(display.y * 0.5f) };

    if (s.style == 1) {

        const float radius = std::max(1.0f, size * 0.28f + thickness * 0.3f + open * size * 0.7f);
        list->AddCircleFilled(centre, radius + thickness, soft, 20);
        list->AddCircleFilled(centre, radius, colour, 20);
        return;
    }

    const float gap = std::clamp(open * size * 0.8f, 0.0f, std::max(0.0f, size - 1.5f));
    const float half = thickness * 0.5f;
    const float cs = std::cos(angle);
    const float sn = std::sin(angle);
    const auto arm = [&](float ux, float uy, float half_width, float inner, float outer_width,
                         ImU32 col) {
        const float dx = ux * cs - uy * sn;
        const float dy = ux * sn + uy * cs;
        const float nx = -dy;
        const float ny = dx;
        const ImVec2 a{ centre.x + dx * outer_width + nx * half_width,
                        centre.y + dy * outer_width + ny * half_width };
        const ImVec2 b{ centre.x + dx * outer_width - nx * half_width,
                        centre.y + dy * outer_width - ny * half_width };
        const ImVec2 c{ centre.x + dx * inner - nx * half_width,
                        centre.y + dy * inner - ny * half_width };
        const ImVec2 d{ centre.x + dx * inner + nx * half_width,
                        centre.y + dy * inner + ny * half_width };
        list->AddQuadFilled(a, b, c, d, col);
    };

    const float dirs[4][2] = { { 1.0f, 0.0f }, { -1.0f, 0.0f }, { 0.0f, 1.0f }, { 0.0f, -1.0f } };
    for (const auto& dir : dirs)
        arm(dir[0], dir[1], half + 1.0f, gap, size, soft);
    for (const auto& dir : dirs)
        arm(dir[0], dir[1], half, gap, size, colour);
}

}

bool install() {
    if (g_ready) return true;
    if (g_attempted) return false;
    if (!pattern::module_base("client.dll")) return false;
    g_attempted = true;

    const std::uintptr_t filter_init = pattern::find("client.dll", addr::tracefilterinit);
    if (!filter_init) {
        log::write("penetration: trace filter signature not found");
        return false;
    }

    const std::uintptr_t setup = pattern::find("client.dll", addr::tracebulletinit);
    if (!setup) {
        log::write("penetration: bullet trace init signature not found");
        return false;
    }

    const std::uintptr_t bullet = pattern::find("client.dll", addr::tracebullet);
    if (!bullet) {
        log::write("penetration: bullet trace signature not found");
        return false;
    }

    g_filter_init = reinterpret_cast<filter_init_fn>(filter_init);
    g_trace_setup = reinterpret_cast<trace_setup_fn>(setup);
    g_bullet_trace = reinterpret_cast<bullet_trace_fn>(bullet);
    g_ready = true;

    log::write("penetration: ready (filter=%p setup=%p bullet=%p)",
               reinterpret_cast<void*>(filter_init), reinterpret_cast<void*>(setup),
               reinterpret_cast<void*>(bullet));
    return true;
}

void tick(bool menu_open) {
    if (!cfg().enabled) {
        g_state = state::unavailable;
        return;
    }
    if (!g_ready) return;

    state next = state::unavailable;
    __try {
        next = probe();
    } __except (EXCEPTION_EXECUTE_HANDLER) {

        g_ready = false;
        next = state::unavailable;
        log::write("penetration: trace faulted, crosshair disabled");
    }
    g_state = next;

    if (menu_open || next == state::unavailable) return;

    ImDrawList* list = ImGui::GetBackgroundDrawList();
    if (!list) return;

    const ImVec2 display = ImGui::GetIO().DisplaySize;
    if (display.x < 32.f || display.y < 32.f) return;

    draw(list, display);
}

}
