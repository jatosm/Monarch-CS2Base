#include "features/visuals/grenades.h"

#include "features/visuals/visuals.h"
#include "sdk/offsets.h"

#include "imgui.h"

#include <windows.h>

#include <cstdio>
#include <cstring>

namespace vsp::grenades {

namespace {

settings g_settings;

enum grenade_kind : int {
    kind_smoke = 0,
    kind_molotov,
    kind_flash,
    kind_he,
    kind_decoy,
    kind_other,
    kind_count,
};

const char* kind_label(int kind) {
    switch (kind) {
    case kind_smoke: return "smoke";
    case kind_molotov: return "molotov";
    case kind_flash: return "flash";
    case kind_he: return "he";
    case kind_decoy: return "decoy";
    default: return "grenade";
    }
}

ImU32 kind_color(int kind, float fade) {
    ImU32 base = IM_COL32(220, 220, 220, 255);
    switch (kind) {
    case kind_smoke: base = IM_COL32(190, 200, 215, 255); break;
    case kind_molotov: base = IM_COL32(255, 138, 76, 255); break;
    case kind_flash: base = IM_COL32(255, 226, 120, 255); break;
    case kind_he: base = IM_COL32(255, 96, 96, 255); break;
    case kind_decoy: base = IM_COL32(180, 255, 190, 255); break;
    default: break;
    }

    const int alpha = static_cast<int>(255.0f * (fade < 0.0f ? 0.0f : fade > 1.0f ? 1.0f : fade));
    return (base & 0x00FFFFFF) | (static_cast<ImU32>(alpha) << 24);
}

bool contains_ci(const char* haystack, const char* needle) {
    if (!haystack || !needle) return false;
    const std::size_t length = std::strlen(needle);
    for (const char* p = haystack; *p; ++p) {
        std::size_t i = 0;
        while (i < length && p[i]) {
            char a = p[i];
            char b = needle[i];
            if (a >= 'A' && a <= 'Z') a = static_cast<char>(a - 'A' + 'a');
            if (b >= 'A' && b <= 'Z') b = static_cast<char>(b - 'A' + 'a');
            if (a != b) break;
            ++i;
        }
        if (i == length) return true;
    }
    return false;
}

int classify(const char* name) {
    if (contains_ci(name, "smokegrenade")) return kind_smoke;
    if (contains_ci(name, "molotov") || contains_ci(name, "incendiary")) return kind_molotov;
    if (contains_ci(name, "flashbang")) return kind_flash;
    if (contains_ci(name, "hegrenade")) return kind_he;
    if (contains_ci(name, "decoy")) return kind_decoy;
    return kind_other;
}

struct trail {
    std::uintptr_t entity = 0;
    visuals::vec3 points[48]{};
    int count = 0;
    unsigned long long last = 0;
};

trail g_trails[24]{};

trail* trail_for(std::uintptr_t entity) {
    for (trail& entry : g_trails) {
        if (entry.entity == entity) return &entry;
    }
    for (trail& entry : g_trails) {
        if (!entry.entity) {
            entry = trail{};
            entry.entity = entity;
            return &entry;
        }
    }

    trail* oldest = &g_trails[0];
    for (trail& entry : g_trails) {
        if (entry.last < oldest->last) oldest = &entry;
    }
    *oldest = trail{};
    oldest->entity = entity;
    return oldest;
}

void push_point(trail& entry, const visuals::vec3& point) {
    if (entry.count > 0) {
        const visuals::vec3& last = entry.points[entry.count - 1];
        const float dx = point.x - last.x;
        const float dy = point.y - last.y;
        const float dz = point.z - last.z;
        if (dx * dx + dy * dy + dz * dz < 4.0f) return;
    }

    if (entry.count == 48) {
        for (int i = 1; i < 48; ++i) entry.points[i - 1] = entry.points[i];
        --entry.count;
    }

    entry.points[entry.count++] = point;
}

bool entity_position(std::uintptr_t entity, visuals::vec3& out) {
    const std::uintptr_t node = visuals::rd<std::uintptr_t>(entity + off::entity::gamescenenode);
    if (!node) return false;
    return visuals::safe_copy(&out, node + off::scene::origin, sizeof(out));
}

}

settings& cfg() { return g_settings; }

void render() {
    if (!g_settings.enabled) {
        for (trail& entry : g_trails) entry = trail{};
        return;
    }

    const visuals::scene_state& st = visuals::state();
    if (!st.system || !st.view.m[0]) return;

    ImDrawList* dl = ImGui::GetBackgroundDrawList();
    if (!dl) return;

    const unsigned long long now = GetTickCount64();
    const float trail_seconds = g_settings.trail_seconds > 0.25f ? g_settings.trail_seconds : 0.25f;

    for (trail& entry : g_trails) {
        if (entry.entity && !visuals::rd<std::uintptr_t>(entry.entity + 0x10)) {
            entry = trail{};
        }
    }

    for (int index = 64; index < 4096; ++index) {
        const std::uintptr_t entity = visuals::entity_at(st.system, index);
        if (!entity) continue;

        const std::uintptr_t identity = visuals::rd<std::uintptr_t>(entity + 0x10);
        if (!identity) continue;
        const std::uintptr_t name_address = visuals::rd<std::uintptr_t>(identity + 0x20);
        if (!name_address) continue;

        char name[64]{};
        if (!visuals::safe_copy(name, name_address, sizeof(name) - 1)) continue;
        if (!contains_ci(name, "projectile")) continue;

        const int kind = classify(name);
        if (kind == kind_other) continue;

        const bool smoke_live = kind == kind_smoke &&
                                visuals::rd<unsigned char>(entity + off::smoke::didsmoke) != 0;

        visuals::vec3 origin{};
        if (!entity_position(entity, origin)) continue;

        if (g_settings.tracers) {
            trail* entry = trail_for(entity);
            if (entry) {
                push_point(*entry, origin);
                entry->last = now;

                if (entry->count > 1) {
                    ImVec2 screen[48]{};
                    int valid = 0;

                    for (int i = 0; i < entry->count; ++i) {
                        ImVec2 point{};
                        if (!visuals::world_to_screen(st.view, entry->points[i], point)) continue;
                        screen[valid++] = point;
                    }

                    if (valid > 1) {
                        dl->AddPolyline(screen, valid, kind_color(kind, 1.0f), 0, 2.0f);
                    }
                }
            }
        }

        ImVec2 at{};
        if (!visuals::world_to_screen(st.view, origin, at)) continue;

        char label[64]{};
        std::snprintf(label, sizeof(label), "%s%s", kind_label(kind), smoke_live ? " (live)" : "");
        visuals::text(dl, at, kind_color(kind, 1.0f), label);
    }

    for (trail& entry : g_trails) {
        if (entry.entity && now - entry.last > static_cast<unsigned long long>(trail_seconds * 1000.0f)) {
            entry = trail{};
        }
    }
}

}
