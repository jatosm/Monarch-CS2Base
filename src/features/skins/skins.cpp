#include "features/skins/skins.h"

#include "core/log.h"
#include "core/pattern.h"
#include "features/skins/econ.h"
#include "features/visuals/visuals.h"
#include "sdk/offsets.h"
#include "sdk/schema.h"

#include <windows.h>

namespace vsp::skins {

namespace {

settings g_settings{};

const loadout& active() { return g_settings.for_team(visuals::state().localteam); }

constexpr std::uintptr_t k_set_attribute = 0x11A2D30;
constexpr std::uintptr_t k_set_mesh_mask = 0xAC7690;
constexpr std::uintptr_t k_build_modern = 0xE42820;

using set_attribute_fn = void(__fastcall*)(std::uintptr_t list, const char* name, float value);
using set_mesh_mask_fn = void(__fastcall*)(std::uintptr_t model_state, std::uint64_t* mask);
using build_modern_fn = void(__fastcall*)(std::uintptr_t item_view, std::uintptr_t entity, int a,
                                          int b, int c, int d, void* e);

struct applied_state {
    std::uintptr_t weapon = 0;
    int def = 0;
    int kit = 0;
    float wear = -1.0f;
    int seed = -1;
    int stattrak = -1;
};

applied_state g_applied{};

std::uintptr_t g_applied_pawn = 0;
std::uintptr_t g_applied_view = 0;
std::uint64_t g_frame = 0;
std::uint64_t g_applied_frame = 0;
std::uint64_t g_knife_frame = 0;
bool g_frame_stage_hooked = false;

std::uintptr_t hud_weapon_model(std::uintptr_t system, std::uintptr_t local, std::uintptr_t weapon) {
    const std::uint32_t arms_handle = visuals::rd<std::uint32_t>(local + sch::pawn::hudmodelarms);
    const std::uintptr_t arms = visuals::entity_from_handle(system, arms_handle);
    if (!arms) return 0;

    const std::uintptr_t arms_node = visuals::rd<std::uintptr_t>(arms + off::entity::gamescenenode);
    if (!arms_node) return 0;

    for (std::uintptr_t child = visuals::rd<std::uintptr_t>(arms_node + sch::scene::child);
         child > 0x10000;
         child = visuals::rd<std::uintptr_t>(child + sch::scene::nextsibling)) {
        const std::uintptr_t owner = visuals::rd<std::uintptr_t>(child + sch::scene::owner);
        if (!owner || owner < 0x10000) continue;

        const std::uint32_t owner_handle = visuals::rd<std::uint32_t>(owner + 0x520);
        if (owner_handle && visuals::entity_from_handle(system, owner_handle) == weapon) {
            return owner;
        }
    }
    return 0;
}

void invalidate_description(std::uintptr_t item_view) {
    static const std::uintptr_t fn = pattern::find(
        "client.dll", "48 89 5C 24 ?? 48 89 74 24 ?? 57 48 83 EC 20 48 8D B9 ?? ?? ?? ?? 48 8B F1");
    if (fn && item_view) reinterpret_cast<void(__fastcall*)(std::uintptr_t)>(fn)(item_view);
}

bool still_painted(std::uintptr_t item_view, int kit) {
    if (!item_view || kit <= 0) return false;
    if (visuals::rd<std::uint8_t>(item_view + sch::itemview::initialized) != 1) return false;

    const std::uintptr_t list = item_view + sch::itemview::attributelist;
    const int count = visuals::rd<int>(list + sch::attribute::count);
    const std::uintptr_t data = visuals::rd<std::uintptr_t>(list + sch::attribute::data);
    if (count <= 0 || count > 512 || data < 0x10000) return false;

    const float prefab = static_cast<float>(kit);
    for (int i = 0; i < count; ++i) {
        const std::uintptr_t entry = data + static_cast<std::uintptr_t>(i) * sch::attribute::stride;
        if (visuals::rd<float>(entry + sch::attribute::value) == prefab) return true;
    }
    return false;
}

void set_bodygroup(std::uintptr_t entity, int group, unsigned value) {
    static const std::uintptr_t fn =
        pattern::find("client.dll", "85 D2 0F 88 ?? ?? ?? ?? 55 56 57");
    if (fn && entity) {
        reinterpret_cast<void(__fastcall*)(std::uintptr_t, int, unsigned)>(fn)(entity, group, value);
    }
}

constexpr std::uintptr_t k_subclass_id = 0x380;

using set_player_model_fn = void(__fastcall*)(std::uintptr_t entity, const char* model);
using get_viewmodel_fn = void(__fastcall*)(std::uintptr_t weapon);

std::uint32_t murmur_lower(const char* str, int len, std::uint32_t seed) {
    constexpr std::uint32_t m = 0x5bd1e995;
    constexpr int r = 24;

    std::uint32_t h = seed ^ static_cast<std::uint32_t>(len);
    int i = 0;
    while (len >= 4) {
        std::uint32_t k = static_cast<std::uint32_t>(static_cast<unsigned char>(str[i])) |
                          (static_cast<std::uint32_t>(static_cast<unsigned char>(str[i + 1])) << 8) |
                          (static_cast<std::uint32_t>(static_cast<unsigned char>(str[i + 2])) << 16) |
                          (static_cast<std::uint32_t>(static_cast<unsigned char>(str[i + 3])) << 24);
        k *= m;
        k ^= k >> r;
        k *= m;
        h *= m;
        h ^= k;
        i += 4;
        len -= 4;
    }

    switch (len) {
    case 3:
        h ^= static_cast<std::uint32_t>(static_cast<unsigned char>(str[i + 2])) << 16;
        [[fallthrough]];
    case 2:
        h ^= static_cast<std::uint32_t>(static_cast<unsigned char>(str[i + 1])) << 8;
        [[fallthrough]];
    case 1:
        h ^= static_cast<std::uint32_t>(static_cast<unsigned char>(str[i]));
        h *= m;
        break;
    default:
        break;
    }

    h ^= h >> 13;
    h *= m;
    h ^= h >> 15;
    return h;
}

std::uint32_t subclass_token(std::int16_t def_index) {
    char buffer[16]{};
    int len = 0;
    int value = def_index;
    if (value < 0) {
        buffer[len++] = '-';
        value = -value;
    }

    char digits[12]{};
    int count = 0;
    do {
        digits[count++] = static_cast<char>('0' + value % 10);
        value /= 10;
    } while (value);
    while (count) buffer[len++] = digits[--count];

    return murmur_lower(buffer, len, 0x31415926);
}

std::uint32_t g_knife_applied_def = 0;
std::uint32_t g_knife_applied_kit = 0;

std::uintptr_t g_knife_applied_weapon = 0;
std::uintptr_t g_knife_applied_view = 0;

void apply_knife(std::uintptr_t weapon, std::uintptr_t item_view, std::uintptr_t system,
                 std::uintptr_t local, std::uintptr_t client, std::uint16_t def, int kit) {

    const std::uint32_t wanted = subclass_token(static_cast<std::int16_t>(def));
    const std::uint32_t current = visuals::rd<std::uint32_t>(weapon + k_subclass_id);

    const bool already_applied = g_knife_applied_weapon == weapon &&
                                 g_knife_applied_view == item_view &&
                                 g_knife_applied_def == def &&
                                 g_knife_applied_kit == static_cast<std::uint32_t>(kit) &&
                                 current == wanted;

    if (already_applied && (still_painted(item_view, kit) || g_frame - g_knife_frame < 60))
        return;

    if (current != wanted) {
        visuals::write_bytes(weapon + k_subclass_id, &wanted, sizeof(wanted));

        const std::uintptr_t get_viewmodel_address = pattern::find(
            "client.dll", "40 53 48 83 EC 20 48 8B D9 E8 ?? ?? ?? ?? 48 83 BB 88 03 00 00 00");
        const std::uintptr_t set_model_address = pattern::find(
            "client.dll", "40 53 48 83 EC ?? 48 8B D9 4C 8B C2 48 8B 0D ?? ?? ?? ?? 48 8D 54 24");

        if (get_viewmodel_address) {
            reinterpret_cast<get_viewmodel_fn>(get_viewmodel_address)(weapon);
        }

        const char* model = nullptr;
        for (int i = 0; i < econ::knife_count(); ++i) {
            if (econ::knife_def(i) == def) {
                model = econ::knife_model(i);
                break;
            }
        }

        if (set_model_address && model && *model) {
            reinterpret_cast<set_player_model_fn>(set_model_address)(weapon, model);
        }
    }

    std::uint16_t def_index = def;
    visuals::write_bytes(item_view + sch::itemview::defindex, &def_index, sizeof(def_index));
    visuals::write_bytes(item_view + sch::itemview::itemidhigh, "\xFF\xFF\xFF\xFF", 4);
    visuals::write_bytes(item_view + sch::itemview::initialized, "\x01", 1);
    visuals::write_bytes(item_view + sch::itemview::disallowsoc, "\x00", 1);
    visuals::write_bytes(item_view + sch::itemview::restorematerial, "\x01", 1);

    const auto set_attribute = reinterpret_cast<set_attribute_fn>(client + k_set_attribute);
    const std::uintptr_t lists[2] = { item_view + sch::itemview::attributelist,
                                      item_view + sch::itemview::networked };
    for (const std::uintptr_t list : lists) {
        if (!list) continue;
        set_attribute(list, "set item texture prefab", static_cast<float>(kit));
        set_attribute(list, "set item texture seed", static_cast<float>(active().seed));
        set_attribute(list, "set item texture wear", active().wear);
    }

    int paint = kit;
    visuals::write_bytes(weapon + sch::econ::fallbackpaintkit, &paint, sizeof(paint));
    int seed = active().seed;
    visuals::write_bytes(weapon + sch::econ::fallbackseed, &seed, sizeof(seed));
    float wear = active().wear;
    visuals::write_bytes(weapon + sch::econ::fallbackwear, &wear, sizeof(wear));
    int stattrak = -1;
    visuals::write_bytes(weapon + sch::econ::fallbackstattrak, &stattrak, sizeof(stattrak));

    const std::uintptr_t hud = hud_weapon_model(system, local, weapon);

    const auto set_mask = reinterpret_cast<set_mesh_mask_fn>(client + k_set_mesh_mask);
    const std::uintptr_t weapon_node =
        visuals::rd<std::uintptr_t>(weapon + off::entity::gamescenenode);
    if (weapon_node) {
        std::uint64_t mask = 0xFFFFFFFFull;
        set_mask(weapon_node + off::scene::modelstate, &mask);
    }
    if (hud) {
        const std::uintptr_t hud_node = visuals::rd<std::uintptr_t>(hud + off::entity::gamescenenode);
        if (hud_node) {
            std::uint64_t mask = 0xFFFFFFFFull;
            set_mask(hud_node + off::scene::modelstate, &mask);
        }
    }

    const auto build = reinterpret_cast<build_modern_fn>(client + k_build_modern);
    build(item_view, weapon, 0, 2048, 0, 0, nullptr);
    if (hud) build(item_view, hud, 0, 2048, 0, 0, nullptr);
    visuals::write_bytes(item_view + sch::itemview::initialized, "\x01", 1);
    invalidate_description(item_view);

    g_knife_applied_weapon = weapon;
    g_knife_applied_view = item_view;
    g_knife_applied_def = def;
    g_knife_applied_kit = static_cast<std::uint32_t>(kit);
    g_knife_frame = g_frame;
    log::write("[skin] knife def=%d kit=%d hud=%p", def, kit, reinterpret_cast<void*>(hud));
}

constexpr std::uintptr_t k_gloves_item_view = 0x17A0;
constexpr std::uintptr_t k_reapply_gloves = 0x179D;
constexpr std::uintptr_t k_collision = 0xD30;
constexpr std::uint64_t k_faux_item_id = 0xf000000000000010ull;

std::uint32_t g_glove_applied = 0;
int g_glove_applied_kit = 0;
std::uint32_t g_agent_applied = 0;

std::uintptr_t g_agent_applied_pawn = 0;

void apply_gloves(std::uintptr_t local, std::uintptr_t client, std::uint16_t def, int kit) {
    const std::uintptr_t item_view = local + k_gloves_item_view;
    const std::uint16_t current = visuals::rd<std::uint16_t>(item_view + sch::itemview::defindex);
    const bool needs = visuals::rd<bool>(local + k_reapply_gloves);

    if (current == def && g_glove_applied == def && g_glove_applied_kit == kit && !needs) return;

    visuals::write_bytes(item_view + sch::itemview::defindex, &def, sizeof(def));

    std::uint64_t item_id = k_faux_item_id;
    visuals::write_bytes(item_view + sch::itemview::itemid, &item_id, sizeof(item_id));
    std::uint32_t high = static_cast<std::uint32_t>(item_id >> 32);
    std::uint32_t low = static_cast<std::uint32_t>(item_id);
    visuals::write_bytes(item_view + sch::itemview::itemidhigh, &high, sizeof(high));
    visuals::write_bytes(item_view + sch::itemview::itemidlow, &low, sizeof(low));
    visuals::write_bytes(item_view + sch::itemview::restorematerial, "", 1);
    visuals::write_bytes(item_view + sch::itemview::initialized, "", 1);
    visuals::write_bytes(item_view + sch::itemview::disallowsoc, "", 1);

    const auto set_attribute = reinterpret_cast<set_attribute_fn>(client + k_set_attribute);
    const std::uintptr_t lists[2] = { item_view + sch::itemview::attributelist,
                                      item_view + sch::itemview::networked };
    for (const std::uintptr_t list : lists) {
        if (!list) continue;
        set_attribute(list, "set item texture prefab", static_cast<float>(kit));
        set_attribute(list, "set item texture seed", static_cast<float>(active().seed));
        set_attribute(list, "set item texture wear", active().wear);
    }

    visuals::write_bytes(local + k_reapply_gloves, "\u0001", 1);
    if (auto** vtable = *reinterpret_cast<void***>(local)) {
        reinterpret_cast<void(__fastcall*)(void*, int)>(vtable[10])(reinterpret_cast<void*>(local), 1);
    }
    const int team = visuals::state().localteam;
    set_bodygroup(local, 0, 1u);
    set_bodygroup(local, team == 2 ? 0 : 1, 1u);

    g_glove_applied = def;
    g_glove_applied_kit = kit;
    log::write("[skin] gloves def=%d kit=%d", def, kit);
}

void apply_agent(std::uintptr_t local, std::uintptr_t client, std::uint16_t def) {
    (void)client;
    const char* model = nullptr;
    for (int i = 0; i < econ::agent_count(); ++i) {
        if (econ::agent_def(i) == def) {
            model = econ::agent_model(i);
            break;
        }
    }
    if (!model || !*model) return;

    static std::uintptr_t set_model_address = 0;
    if (!set_model_address) {
        set_model_address = pattern::find(
            "client.dll", "40 53 48 83 EC ?? 48 8B D9 4C 8B C2 48 8B 0D ?? ?? ?? ?? 48 8D 54 24");
        if (!set_model_address) {
            log::write("[skin] agent: player model signature not found");
            return;
        }
    }

    if (g_agent_applied == def && g_agent_applied_pawn == local) return;

    __try {
        reinterpret_cast<set_player_model_fn>(set_model_address)(local, model);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        log::write("[skin] agent def=%d: model call faulted, agent path disabled", def);
        return;
    }

    const float mins[3] = { -16.0f, -16.0f, 0.0f };
    const float maxs[3] = { 16.0f, 16.0f, 72.0f };
    visuals::write_bytes(local + k_collision + 0x40, mins, sizeof(mins));
    visuals::write_bytes(local + k_collision + 0x4C, maxs, sizeof(maxs));

    g_agent_applied = def;
    g_agent_applied_pawn = local;
    log::write("[skin] agent def=%d model=%s setmodel=%p", def, model,
               reinterpret_cast<void*>(set_model_address));
}

}

settings& cfg() { return g_settings; }

void apply_stage(int stage) {
    if (!econ::ready() && !econ::init()) return;

    const visuals::scene_state& st = visuals::state();

    if (!st.local) return;

    const int health = visuals::rd<int>(st.local + off::entity::health);
    if (health <= 0 || health > 100) return;

    const int side = st.localteam == 3 ? 1 : 0;

    const std::uintptr_t services =
        visuals::rd<std::uintptr_t>(st.local + off::pawn::weaponservices);
    const std::uintptr_t weapon =
        services ? visuals::entity_from_handle(
                       st.system, visuals::rd<std::uint32_t>(
                                       services + off::weaponservices::activeweapon))
                 : 0;
    if (!weapon) return;

    const std::uintptr_t client = st.client;
    if (!client) return;

    if (stage != 6) {

    if (econ::glove_count() > 0) {
        const int index = active().glove;
        if (index >= 0 && index < econ::glove_count()) {
            const int kit = index < k_item_slots ? active().glove_kits[index] : 0;
            if (kit > 0) apply_gloves(st.local, client, econ::glove_def(index), kit);
        }
    }

    if (active().agent_enabled && econ::agent_count() > 0) {
        if (active().agent >= 0 && active().agent < econ::agent_count()) {

            const int agent_side = econ::agent_team(active().agent);
            if (agent_side < 0 || agent_side == side) {
                apply_agent(st.local, client, econ::agent_def(active().agent));
            } else {

                static int last_blocked = -1;
                if (last_blocked != active().agent) {
                    last_blocked = active().agent;
                    log::write("[skin] agent def=%d blocked: agent side=%d, playing=%d",
                               econ::agent_def(active().agent), agent_side, side);
                }
            }
        }
    }

    if (econ::knife_count() > 0) {
        const int index = active().knife;
        if (index >= 0 && index < econ::knife_count()) {
            const int kit = index < k_item_slots ? active().knife_kits[index] : 0;
            const std::uintptr_t knife_item_view =
                weapon + sch::econ::attributemanager + sch::attributes::item;
            const std::uint16_t held_def =
                visuals::rd<std::uint16_t>(knife_item_view + sch::itemview::defindex);
            if (kit > 0 && held_def && econ::is_knife_def(held_def)) {
                apply_knife(weapon, knife_item_view, st.system, st.local, client,
                            econ::knife_def(index), kit);
                return;
            }
        }
    }

    }

    if (stage == 7) return;

    const std::uintptr_t item_view = weapon + sch::econ::attributemanager + sch::attributes::item;
    if (!item_view) return;
    const std::uint16_t def = visuals::rd<std::uint16_t>(item_view + sch::itemview::defindex);
    if (!def) return;

    const int econ_weapons = econ::weapon_count();
    int index = -1;
    for (int i = 0; i < econ_weapons; ++i) {
        if (econ::weapon_def(i) == def) {
            index = i;
            break;
        }
    }
    if (index < 0 || index >= k_item_slots) return;
    const int kit = active().weapon_kits[index];
    if (kit <= 0) return;

    if (g_applied_pawn != st.local) {
        g_applied_pawn = st.local;
        g_applied = {};
        g_applied_view = 0;
    }
    const int current_kit = visuals::rd<int>(weapon + sch::econ::fallbackpaintkit);
    const applied_state wanted{ weapon, def, kit, active().wear, active().seed,
                                active().stattrak };
    const bool same = current_kit == kit && wanted.weapon == g_applied.weapon &&
                      wanted.def == g_applied.def && wanted.kit == g_applied.kit &&
                      wanted.wear == g_applied.wear && wanted.seed == g_applied.seed &&
                      wanted.stattrak == g_applied.stattrak;
    if (same && item_view == g_applied_view && still_painted(item_view, kit)) {
        return;
    }

    if (same && item_view == g_applied_view && g_frame - g_applied_frame < 60) {
        return;
    }
    if (same && item_view == g_applied_view) {

        log::write("[skin] repaint def=%d kit=%d: paint was gone", def, kit);
    }

    const std::uint32_t account_id = 0;
    (void)account_id;

    visuals::write_bytes(item_view + sch::itemview::itemidhigh, "\xFF\xFF\xFF\xFF", 4);
    visuals::write_bytes(item_view + sch::itemview::initialized, "\x01", 1);
    visuals::write_bytes(item_view + sch::itemview::disallowsoc, "\x00", 1);
    visuals::write_bytes(item_view + sch::itemview::restorematerial, "\x01", 1);

    const auto set_attribute = reinterpret_cast<set_attribute_fn>(client + k_set_attribute);
    const std::uintptr_t lists[2] = { item_view + sch::itemview::attributelist,
                                      item_view + sch::itemview::networked };

    for (const std::uintptr_t list : lists) {
        if (!list) continue;
        set_attribute(list, "set item texture prefab", static_cast<float>(kit));
        set_attribute(list, "set item texture seed", static_cast<float>(active().seed));
        set_attribute(list, "set item texture wear", active().wear);
    }

    int paint = kit;
    visuals::write_bytes(weapon + sch::econ::fallbackpaintkit, &paint, sizeof(paint));
    int seed = active().seed;
    visuals::write_bytes(weapon + sch::econ::fallbackseed, &seed, sizeof(seed));
    float wear = active().wear;
    visuals::write_bytes(weapon + sch::econ::fallbackwear, &wear, sizeof(wear));
    int stattrak = active().stattrak > 0 ? 0 : -1;
    visuals::write_bytes(weapon + sch::econ::fallbackstattrak, &stattrak, sizeof(stattrak));

    const std::uintptr_t hud = hud_weapon_model(st.system, st.local, weapon);

    const std::uintptr_t weapon_node =
        visuals::rd<std::uintptr_t>(weapon + off::entity::gamescenenode);
    if (weapon_node) {
        const auto set_mask = reinterpret_cast<set_mesh_mask_fn>(client + k_set_mesh_mask);
        std::uint64_t mask = 0xFFFFFFFFull;
        set_mask(weapon_node + off::scene::modelstate, &mask);
    }
    if (hud) {
        const std::uintptr_t hud_node =
            visuals::rd<std::uintptr_t>(hud + off::entity::gamescenenode);
        if (hud_node) {
            const auto set_mask = reinterpret_cast<set_mesh_mask_fn>(client + k_set_mesh_mask);
            std::uint64_t mask = 0xFFFFFFFFull;
            set_mask(hud_node + off::scene::modelstate, &mask);
        }
    }

    const auto build = reinterpret_cast<build_modern_fn>(client + k_build_modern);
    build(item_view, weapon, 0, 2048, 0, 0, nullptr);
    if (hud) build(item_view, hud, 0, 2048, 0, 0, nullptr);

    visuals::write_bytes(item_view + sch::itemview::initialized, "\x01", 1);
    invalidate_description(item_view);

    g_applied = { weapon, def, kit, active().wear, active().seed, active().stattrak };
    g_applied_pawn = st.local;
    g_applied_view = item_view;
    g_applied_frame = g_frame;
    log::write("[skin] def=%d kit=%d wear=%.3f seed=%d hud=%p", def, kit, active().wear,
               active().seed, reinterpret_cast<void*>(hud));
}

void frame_stage(int stage) {
    if (stage == 6) ++g_frame;
    if (stage == 6 || stage == 7) apply_stage(stage);
}

void set_frame_stage_hook(bool installed) { g_frame_stage_hooked = installed; }

void tick() {

    if (!g_frame_stage_hooked) apply_stage(0);
}

}
