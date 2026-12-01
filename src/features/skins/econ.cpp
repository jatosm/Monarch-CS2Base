#include "features/skins/econ.h"
#include "features/skins/vpk.h"
#include <unordered_map>

#include "core/log.h"

#include <windows.h>
#include "core/pattern.h"
#include "features/visuals/visuals.h"

#include <cstring>
#include <string>
#include <deque>
#include <vector>

namespace vsp::skins::econ {

namespace {

struct weapon_entry {
    const char* class_name;
    const char* token;
    const char* label;
};

const weapon_entry k_weapons[] = {
    { "weapon_ak47", "ak47", "ak-47" },
    { "weapon_m4a1", "m4a1", "m4a4" },
    { "weapon_m4a1_silencer", "m4a1_silencer", "m4a1-s" },
    { "weapon_famas", "famas", "famas" },
    { "weapon_mp5sd", "mp5sd", "mp5-sd" },
    { "weapon_awp", "awp", "awp" },
    { "weapon_deagle", "deagle", "desert eagle" },
    { "weapon_usp_silencer", "usp_silencer", "usp-s" },
    { "weapon_glock", "glock", "glock-18" },
    { "weapon_hkp2000", "hkp2000", "p2000" },
    { "weapon_p250", "p250", "p250" },
    { "weapon_fiveseven", "fiveseven", "five-seven" },
    { "weapon_tec9", "tec9", "tec-9" },
    { "weapon_cz75a", "cz75a", "cz75-auto" },
    { "weapon_revolver", "revolver", "r8 revolver" },
    { "weapon_elite", "elite", "dual berettas" },
    { "weapon_mac10", "mac10", "mac-10" },
    { "weapon_mp9", "mp9", "mp9" },
    { "weapon_mp7", "mp7", "mp7" },
    { "weapon_ump45", "ump45", "ump-45" },
    { "weapon_p90", "p90", "p90" },
    { "weapon_bizon", "bizon", "pp-bizon" },
    { "weapon_galilar", "galilar", "galil ar" },
    { "weapon_sg556", "sg556", "sg 553" },
    { "weapon_aug", "aug", "aug" },
    { "weapon_ssg08", "ssg08", "ssg 08" },
    { "weapon_scar20", "scar20", "scar-20" },
    { "weapon_g3sg1", "g3sg1", "g3sg1" },
    { "weapon_nova", "nova", "nova" },
    { "weapon_xm1014", "xm1014", "xm1014" },
    { "weapon_sawedoff", "sawedoff", "sawed-off" },
    { "weapon_mag7", "mag7", "mag-7" },
    { "weapon_negev", "negev", "negev" },
    { "weapon_m249", "m249", "m249" },
};
constexpr int k_weapon_slots = static_cast<int>(sizeof(k_weapons) / sizeof(k_weapons[0]));

struct kit {
    int id = 0;
    std::string name;
};

struct weapon {
    std::uint16_t def = 0;
    std::string class_name;
    const char* label = nullptr;
    std::string token;
    std::string model;
    std::string image;
    std::vector<int> kits;
};

std::vector<kit> g_kits;
std::vector<weapon> g_weapons;
std::vector<weapon> g_knives;
std::deque<std::string> g_knife_labels;
std::vector<weapon> g_gloves;
std::vector<weapon> g_agents;
std::deque<std::string> g_class_labels;
bool g_ready = false;
bool g_attempted = false;

std::string read_cstring(std::uintptr_t pointer) {
    std::string value;
    if (!pointer) return value;

    char chunk[64]{};
    for (int i = 0; i < 4; ++i) {
        if (!visuals::safe_copy(chunk, pointer + i * 32, sizeof(chunk))) break;
        for (int c = 0; c < 32; ++c) {
            if (chunk[c] == '\0') return value;
            if (chunk[c] < 0x20 || chunk[c] > 0x7E) return std::string{};
            value.push_back(chunk[c]);
        }
    }
    return value;
}

std::string lower_copy(const std::string& value) {
    std::string out = value;
    for (char& c : out)
        if (c >= 'A' && c <= 'Z') c = static_cast<char>(c - 'A' + 'a');
    return out;
}

std::string agent_variant_model(const std::string& class_name, const std::string& prefab) {
    const std::string prefix = "customplayer_";
    if (prefab.empty() || class_name.rfind(prefix, 0) != 0) return prefab;

    std::string base = prefab;
    const std::size_t slash = base.find_last_of("/\\");
    if (slash != std::string::npos) base.erase(0, slash + 1);
    const std::size_t dot = base.rfind('.');
    if (dot != std::string::npos) base.erase(dot);
    if (base.empty()) return prefab;

    const std::string stem = class_name.substr(prefix.size());
    if (stem.size() <= base.size() || stem.compare(0, base.size(), base) != 0) return prefab;

    const std::size_t at = prefab.rfind(base);
    if (at == std::string::npos) return prefab;
    return prefab.substr(0, at) + base + stem.substr(base.size()) + ".vmdl";
}

std::string model_token(const std::string& model) {
    std::string name = model;
    const std::size_t slash = name.find_last_of("/\\");
    if (slash != std::string::npos) name = name.substr(slash + 1);
    if (name.size() > 4 && name.compare(name.size() - 4, 4, ".mdl") == 0)
        name.resize(name.size() - 4);
    static const char* const prefixes[] = {"v_knife_", "v_glove_", "v_"};
    for (const char* prefix : prefixes) {
        const std::string p = prefix;
        if (name.rfind(p, 0) == 0) {
            name = name.substr(p.size());
            break;
        }
    }
    return lower_copy(name);
}

bool contains_token(const std::string& name, const std::string& token) {
    if (token.empty() || name.size() < token.size()) return false;
    for (std::size_t i = 0; i + token.size() <= name.size(); ++i) {
        bool match = true;
        for (std::size_t c = 0; c < token.size(); ++c) {
            char a = name[i + c];
            if (a >= 'A' && a <= 'Z') a = static_cast<char>(a - 'A' + 'a');
            if (a != token[c]) {
                match = false;
                break;
            }
        }
        if (match) return true;
    }
    return false;
}

std::uintptr_t item_schema() {
    const std::uintptr_t function =
        pattern::find("client.dll", "48 83 EC 28 48 8B 05 ?? ?? ?? ?? 48 85 C0 0F 85 81");
    if (!function) return 0;

    using get_system_fn = std::uintptr_t(__fastcall*)();
    const auto get_system = reinterpret_cast<get_system_fn>(function);
    const std::uintptr_t system = get_system();
    if (!system) {
        static bool logged_system = false;
        if (!logged_system) {
            logged_system = true;
            log::write("econ: item system null (fn=%p)", reinterpret_cast<void*>(function));
        }
        return 0;
    }

    const std::uintptr_t schema = visuals::rd<std::uintptr_t>(system + 0x8);
    static bool logged_once = false;
    if (!logged_once) {
        logged_once = true;
        log::write("econ: system=%p schema=%p", reinterpret_cast<void*>(system),
                   reinterpret_cast<void*>(schema));
    }
    return schema;
}

bool parse(std::uintptr_t schema) {
    const int kit_count = visuals::rd<int>(schema + 0x2A0);
    const std::uintptr_t kit_nodes = visuals::rd<std::uintptr_t>(schema + 0x2A8);
    const int def_count = visuals::rd<int>(schema + 0x128);
    const std::uintptr_t def_array = visuals::rd<std::uintptr_t>(schema + 0x130);

    log::write("econ: schema=%p kits=%d/%p defs=%d/%p", reinterpret_cast<void*>(schema),
               kit_count, reinterpret_cast<void*>(kit_nodes), def_count,
               reinterpret_cast<void*>(def_array));
    if (kit_count <= 0 || kit_count > 10000 || !kit_nodes) return false;
    if (def_count <= 0 || def_count > 10000 || !def_array) return false;

    g_kits.clear();
    g_weapons.clear();

    for (int i = 0; i < kit_count; ++i) {
        const std::uintptr_t node = kit_nodes + static_cast<std::uintptr_t>(i) * 32;
        const std::uintptr_t entry = visuals::rd<std::uintptr_t>(node + 24);
        if (!entry) continue;

        const bool legacy_model = visuals::rd<bool>(entry + 0xAE);
        (void)legacy_model;

        kit parsed;
        parsed.id = visuals::rd<int>(entry + 0x0);
        parsed.name = read_cstring(visuals::rd<std::uintptr_t>(entry + 0x8));

        if (parsed.id <= 0 || parsed.name.empty()) continue;
        if (parsed.name == "default" || parsed.name == "workshop_default") continue;
        g_kits.push_back(std::move(parsed));
    }

    struct parsed_def {
        std::string name;
        std::uint16_t index;
        int slot = 0;
        std::string model;
        std::string image;
    };
    std::vector<parsed_def> defs;
    defs.reserve(static_cast<std::size_t>(def_count));
    for (int i = 0; i < def_count; ++i) {
        const std::uintptr_t base = def_array + static_cast<std::uintptr_t>(i) * 32;
        const std::uintptr_t def_object = visuals::rd<std::uintptr_t>(base + 24);
        if (!def_object) continue;

        const std::uint16_t def_index = visuals::rd<std::uint16_t>(def_object + 0x10);
        const std::string name = read_cstring(visuals::rd<std::uintptr_t>(def_object + 0x260));
        if (name.empty()) continue;

        parsed_def parsed;
        parsed.name = name;
        parsed.index = def_index;
        parsed.model = read_cstring(visuals::rd<std::uintptr_t>(def_object + 0x148));
        parsed.image = read_cstring(visuals::rd<std::uintptr_t>(def_object + 0xA8));
        parsed.slot = visuals::rd<int>(def_object + 0x338);
        defs.push_back(std::move(parsed));
    }

    for (int w = 0; w < k_weapon_slots; ++w) {
        const weapon_entry& entry = k_weapons[w];
        const parsed_def* match = nullptr;
        for (const auto& candidate : defs) {
            if (candidate.name == entry.class_name) {
                match = &candidate;
                break;
            }
        }
        if (!match) continue;

        weapon value;
        value.def = match->index;
        value.label = entry.label;
        value.token = entry.token;
        value.class_name = entry.class_name;
        value.image = match->image;
        g_weapons.push_back(std::move(value));
    }

    for (std::size_t k = 0; k < g_kits.size(); ++k) {
        int best = -1;
        std::size_t best_len = 0;
        for (std::size_t w = 0; w < g_weapons.size(); ++w) {
            const std::string& token = g_weapons[w].token;
            if (token.size() <= best_len) continue;
            if (g_kits[k].name.rfind("cu_" + token + "_", 0) != 0) continue;
            best = static_cast<int>(w);
            best_len = token.size();
        }
        if (best >= 0) g_weapons[static_cast<std::size_t>(best)].kits.push_back(static_cast<int>(k));
    }

    for (std::size_t w = 0; w < g_weapons.size(); ++w) {
        if (!g_weapons[w].kits.empty()) continue;
        const std::string& token = g_weapons[w].token;
        for (std::size_t k = 0; k < g_kits.size(); ++k) {
            if (!contains_token(g_kits[k].name, token)) continue;
            bool claimed = false;
            for (const weapon& other : g_weapons) {
                for (const int kit : other.kits) {
                    if (kit == static_cast<int>(k)) {
                        claimed = true;
                        break;
                    }
                }
                if (claimed) break;
            }
            if (!claimed) g_weapons[w].kits.push_back(static_cast<int>(k));
        }
    }

    g_knife_labels.clear();
    g_knives.clear();
    for (const auto& candidate : defs) {
        if (candidate.name.rfind("weapon_knife", 0) != 0) continue;

        std::string label = candidate.name;
        if (label.rfind("weapon_knife_", 0) == 0) label = label.substr(13);
        else if (label == "weapon_knife") label = "default";
        for (char& c : label) {
            if (c == '_') c = ' ';
        }

        g_knife_labels.push_back(label);
        weapon knife;
        knife.def = candidate.index;
        knife.model = candidate.model;
        knife.class_name = candidate.name;
        knife.image = candidate.image;
        knife.label = g_knife_labels.back().c_str();
        knife.token = model_token(candidate.model);

        const std::string model = knife.token;
        for (std::size_t k = 0; k < g_kits.size(); ++k) {
            const std::string& kit_name = g_kits[k].name;
            if (!contains_token(kit_name, "knife")) continue;
            if (!model.empty() && !contains_token(kit_name, model)) continue;
            knife.kits.push_back(static_cast<int>(k));
        }
        if (knife.kits.empty()) {
            for (std::size_t k = 0; k < g_kits.size(); ++k)
                if (contains_token(g_kits[k].name, "knife")) knife.kits.push_back(static_cast<int>(k));
        }
        g_knives.push_back(std::move(knife));
    }

    g_gloves.clear();
    g_agents.clear();
    g_class_labels.clear();
    for (const auto& candidate : defs) {
        const bool glove_slot = candidate.slot == 41;
        const bool agent_slot = candidate.slot == 38;
        if (!glove_slot && !agent_slot) continue;

        if (agent_slot && candidate.model.empty() &&
            candidate.name.rfind("customplayer", 0) != 0)
            continue;
        if (glove_slot && candidate.model.empty() && candidate.image.empty()) continue;

        std::string label = candidate.name;
        if (label.rfind("customplayer_", 0) == 0) label.erase(0, 13);
        for (char& c : label) {
            if (c == '_') c = ' ';
        }
        g_class_labels.push_back(label);

        weapon entry;
        entry.def = candidate.index;
        entry.model = agent_slot ? agent_variant_model(candidate.name, candidate.model)
                                 : candidate.model;
        entry.token = model_token(entry.model);
        entry.class_name = candidate.name;
        entry.image = candidate.image;
        entry.label = g_class_labels.back().c_str();
        (agent_slot ? g_agents : g_gloves).push_back(std::move(entry));
    }

    for (weapon& glove : g_gloves) {
        for (std::size_t k = 0; k < g_kits.size(); ++k) {
            const std::string& kit_name = g_kits[k].name;
            if (!contains_token(kit_name, "glove")) continue;
            if (!glove.token.empty() && !contains_token(kit_name, glove.token)) continue;
            glove.kits.push_back(static_cast<int>(k));
        }
        if (glove.kits.empty()) {
            for (std::size_t k = 0; k < g_kits.size(); ++k)
                if (contains_token(g_kits[k].name, "glove")) glove.kits.push_back(static_cast<int>(k));
        }
    }

    for (const auto& candidate : defs) {
        std::string lowered = candidate.name;
        for (char& c : lowered)
            if (c >= 'A' && c <= 'Z') c = static_cast<char>(c - 'A' + 'a');
        if (lowered.find("glove") == std::string::npos &&
            lowered.find("handwrap") == std::string::npos)
            continue;
        bool present = false;
        for (const weapon& glove : g_gloves) {
            if (glove.def == candidate.index) {
                present = true;
                break;
            }
        }
        if (present) continue;
        weapon entry;
        entry.def = candidate.index;
        entry.token = model_token(candidate.model);
        entry.model = candidate.model;
        entry.class_name = candidate.name;
        entry.image = candidate.image;
        g_class_labels.push_back(candidate.name);
        entry.label = g_class_labels.back().c_str();
        for (std::size_t k = 0; k < g_kits.size(); ++k) {
            const std::string& kit_name = g_kits[k].name;
            if (!contains_token(kit_name, "glove")) continue;
            if (!entry.token.empty() && !contains_token(kit_name, entry.token)) continue;
            entry.kits.push_back(static_cast<int>(k));
        }
        g_gloves.push_back(std::move(entry));
    }

    for (std::size_t i = 0; i < g_agents.size(); ++i) {
        log::write("econ agent %d def=%u class=%s model=%s", static_cast<int>(i),
                   static_cast<unsigned>(g_agents[i].def), g_agents[i].class_name.c_str(),
                   g_agents[i].model.c_str());
    }

    log::write("econ: %d paint kits, %d weapons, %d knives, %d gloves, %d agents",
               static_cast<int>(g_kits.size()), static_cast<int>(g_weapons.size()),
               static_cast<int>(g_knives.size()), static_cast<int>(g_gloves.size()),
               static_cast<int>(g_agents.size()));
    return !g_weapons.empty();
}

}

bool ready() { return g_ready; }

bool build_skin_index();

bool init() {
    if (g_ready) return true;

    static DWORD last_try = 0;
    const DWORD now = GetTickCount();
    if (last_try && now - last_try < 1000) return false;
    last_try = now;

    const std::uintptr_t schema = item_schema();
    if (!schema) return false;

    if (!parse(schema)) return false;

    g_ready = true;

    vpk::init();
    build_skin_index();
    return true;
}

int weapon_count() { return static_cast<int>(g_weapons.size()); }

const char* weapon_class(int index) {
    if (index < 0 || index >= weapon_count()) return "";
    return g_weapons[static_cast<std::size_t>(index)].class_name.c_str();
}

const char* weapon_name(int index) {
    if (index < 0 || index >= weapon_count()) return "-";
    return g_weapons[static_cast<std::size_t>(index)].label;
}

std::uint16_t weapon_def(int index) {
    if (index < 0 || index >= weapon_count()) return 0;
    return g_weapons[static_cast<std::size_t>(index)].def;
}

int paint_count(int weapon_index) {
    if (weapon_index < 0 || weapon_index >= weapon_count()) return 0;
    return static_cast<int>(g_weapons[static_cast<std::size_t>(weapon_index)].kits.size());
}

const char* paint_name(int weapon_index, int slot) {
    if (weapon_index < 0 || weapon_index >= weapon_count()) return "-";
    const weapon& w = g_weapons[static_cast<std::size_t>(weapon_index)];
    if (slot < 0 || slot >= static_cast<int>(w.kits.size())) return "-";
    return g_kits[static_cast<std::size_t>(w.kits[static_cast<std::size_t>(slot)])].name.c_str();
}

int knife_count() { return static_cast<int>(g_knives.size()); }

const char* knife_class(int index) {
    if (index < 0 || index >= knife_count()) return "";
    return g_knives[static_cast<std::size_t>(index)].class_name.c_str();
}

const char* knife_name(int index) {
    if (index < 0 || index >= knife_count()) return "-";
    return g_knives[static_cast<std::size_t>(index)].label;
}

std::uint16_t knife_def(int index) {
    if (index < 0 || index >= knife_count()) return 0;
    return g_knives[static_cast<std::size_t>(index)].def;
}

const char* knife_model(int index) {
    if (index < 0 || index >= knife_count()) return "";
    return g_knives[static_cast<std::size_t>(index)].model.c_str();
}

int knife_paint_count(int knife_index) {
    if (knife_index < 0 || knife_index >= knife_count()) return 0;
    return static_cast<int>(g_knives[static_cast<std::size_t>(knife_index)].kits.size());
}

const char* knife_paint_name(int knife_index, int slot) {
    if (knife_index < 0 || knife_index >= knife_count()) return "-";
    const weapon& k = g_knives[static_cast<std::size_t>(knife_index)];
    if (slot < 0 || slot >= static_cast<int>(k.kits.size())) return "-";
    return g_kits[static_cast<std::size_t>(k.kits[static_cast<std::size_t>(slot)])].name.c_str();
}

int knife_paint_id(int knife_index, int slot) {
    if (knife_index < 0 || knife_index >= knife_count()) return 0;
    const weapon& k = g_knives[static_cast<std::size_t>(knife_index)];
    if (slot < 0 || slot >= static_cast<int>(k.kits.size())) return 0;
    return g_kits[static_cast<std::size_t>(k.kits[static_cast<std::size_t>(slot)])].id;
}

int glove_count() { return static_cast<int>(g_gloves.size()); }
const char* glove_name(int i) {
    if (i < 0 || i >= glove_count()) return "-";
    return g_gloves[static_cast<std::size_t>(i)].label;
}
const char* glove_class(int i) {
    if (i < 0 || i >= glove_count()) return "";
    return g_gloves[static_cast<std::size_t>(i)].class_name.c_str();
}
const char* glove_model(int i) {
    if (i < 0 || i >= glove_count()) return "";
    return g_gloves[static_cast<std::size_t>(i)].model.c_str();
}
std::uint16_t glove_def(int i) {
    if (i < 0 || i >= glove_count()) return 0;
    return g_gloves[static_cast<std::size_t>(i)].def;
}

int agent_count() { return static_cast<int>(g_agents.size()); }
const char* agent_name(int i) {
    if (i < 0 || i >= agent_count()) return "-";
    return g_agents[static_cast<std::size_t>(i)].label;
}
int agent_team(int i) {
    if (i < 0 || i >= agent_count()) return -1;

    const std::string& cls = g_agents[static_cast<std::size_t>(i)].class_name;
    if (cls.find("ctm") != std::string::npos) return 1;
    if (cls.find("_tm_") != std::string::npos) return 0;
    return -1;
}

const char* agent_class(int i) {
    if (i < 0 || i >= agent_count()) return "";
    return g_agents[static_cast<std::size_t>(i)].class_name.c_str();
}
std::uint16_t agent_def(int i) {
    if (i < 0 || i >= agent_count()) return 0;
    return g_agents[static_cast<std::size_t>(i)].def;
}
const char* agent_image(int i) {
    if (i < 0 || i >= agent_count()) return "";
    return g_agents[static_cast<std::size_t>(i)].image.c_str();
}
const char* agent_model(int i) {
    if (i < 0 || i >= agent_count()) return "";
    return g_agents[static_cast<std::size_t>(i)].model.c_str();
}

int glove_kit_count(int glove_index) {
    if (glove_index < 0 || glove_index >= glove_count()) return 0;
    return static_cast<int>(g_gloves[static_cast<std::size_t>(glove_index)].kits.size());
}

const char* glove_kit_name(int glove_index, int slot) {
    if (glove_index < 0 || glove_index >= glove_count()) return "-";
    const weapon& glove = g_gloves[static_cast<std::size_t>(glove_index)];
    if (slot < 0 || slot >= static_cast<int>(glove.kits.size())) return "-";
    return g_kits[static_cast<std::size_t>(glove.kits[static_cast<std::size_t>(slot)])].name.c_str();
}

int glove_kit_id(int glove_index, int slot) {
    if (glove_index < 0 || glove_index >= glove_count()) return 0;
    const weapon& glove = g_gloves[static_cast<std::size_t>(glove_index)];
    if (slot < 0 || slot >= static_cast<int>(glove.kits.size())) return 0;
    return g_kits[static_cast<std::size_t>(glove.kits[static_cast<std::size_t>(slot)])].id;
}

int glove_paint_count() { return glove_count() > 0 ? glove_kit_count(0) : 0; }

const char* glove_paint_name(int slot) { return glove_kit_name(0, slot); }

int glove_paint_id(int slot) { return glove_kit_id(0, slot); }

struct skin_pair {
    int kit = 0;
    std::string name;
    std::string image;
};

std::unordered_map<int, std::vector<skin_pair>> g_skin_pairs;
std::unordered_map<std::string, int> g_kit_by_name;
bool g_skins_built = false;

std::string stem_of(const std::string& path) {
    const std::size_t slash = path.find_last_of("/\\");
    return slash == std::string::npos ? path : path.substr(slash + 1);
}

std::string class_for(int category, int index) {
    if (category == 1) {
        if (index < 0 || index >= knife_count()) return {};
        return g_knives[static_cast<std::size_t>(index)].class_name;
    }
    if (category == 2) {
        if (index < 0 || index >= glove_count()) return {};
        return g_gloves[static_cast<std::size_t>(index)].class_name;
    }
    if (index < 0 || index >= weapon_count()) return {};
    return g_weapons[static_cast<std::size_t>(index)].class_name;
}

int paint_id(int weapon_index, int slot) {
    if (weapon_index < 0 || weapon_index >= weapon_count()) return 0;
    const auto& kits = g_weapons[static_cast<std::size_t>(weapon_index)].kits;
    if (slot < 0 || slot >= static_cast<int>(kits.size())) return 0;
    const int kit_index = kits[static_cast<std::size_t>(slot)];
    if (kit_index < 0 || kit_index >= static_cast<int>(g_kits.size())) return 0;
    return g_kits[static_cast<std::size_t>(kit_index)].id;
}

bool is_knife_def(std::uint16_t def_index) {
    for (const weapon& knife : g_knives) {
        if (knife.def == def_index) return true;
    }
    return false;
}

int kit_id_for_token(const char* token) {
    if (!token || !*token) return 0;
    const std::string needle = lower_copy(token);
    int best_id = 0;
    int best_score = 0;
    for (const kit& k : g_kits) {
        const std::string name = lower_copy(k.name);
        int score = 0;
        if (name == needle) score = 3000;
        else if (name.size() >= needle.size() &&
                 name.compare(name.size() - needle.size(), needle.size(), needle) == 0)
            score = 2000 + static_cast<int>(needle.size());
        else if (name.find(needle) != std::string::npos)
            score = 1000 + static_cast<int>(needle.size());
        if (score > best_score) {
            best_score = score;
            best_id = k.id;
        }
    }
    return best_id;
}

bool build_skin_index() {
    if (g_skins_built) return true;
    if (!vpk::ready()) return false;
    g_skins_built = true;

    std::unordered_map<std::string, int> keys;
    const auto add_keys = [&](int category, int count) {
        for (int i = 0; i < count; ++i) {
            const std::string name = class_for(category, i);
            if (!name.empty()) keys.emplace(name, category * 1000 + i);
        }
    };
    add_keys(0, weapon_count());
    add_keys(1, knife_count());
    add_keys(2, glove_count());

    std::unordered_map<std::string, int> kit_by_name;
    for (const kit& k : g_kits) kit_by_name.emplace(k.name, k.id);

    const std::string suffix = "_light_png";
    int previews = 0;
    for (const std::string& image : vpk::list("")) {
        if (image.size() <= suffix.size() ||
            image.compare(image.size() - suffix.size(), suffix.size(), suffix) != 0)
            continue;
        ++previews;
        const std::string stem = image.substr(0, image.size() - suffix.size());

        int key = -1;
        std::string kit_name;
        for (std::size_t i = stem.find('_', 1); i != std::string::npos;
             i = stem.find('_', i + 1)) {
            const auto found = keys.find(stem.substr(0, i));
            if (found == keys.end()) continue;
            key = found->second;
            kit_name = stem.substr(i + 1);
        }
        if (key < 0 || kit_name.empty()) continue;
        const auto kit_it = kit_by_name.find(kit_name);
        const int kit_id = kit_it != kit_by_name.end() ? kit_it->second
                                                       : kit_id_for_token(kit_name.c_str());
        if (kit_id <= 0) continue;

        auto& list = g_skin_pairs[key];
        bool duplicate = false;
        for (const skin_pair& existing : list) {
            if (existing.kit == kit_id) {
                duplicate = true;
                break;
            }
        }
        if (!duplicate) list.push_back(skin_pair{kit_id, kit_name, image});
    }

    for (int index = 0; index < glove_count(); ++index) {
        if (!g_skin_pairs[2 * 1000 + index].empty()) continue;
        std::string def = class_for(2, index);
        std::string token = def.rfind("weapon_gloves_", 0) == 0
                                ? def.substr(std::strlen("weapon_gloves_"))
                                : def;
        if (token.empty()) continue;
        for (const std::string& image : vpk::list("")) {
            if (image.size() <= suffix.size() ||
                image.compare(image.size() - suffix.size(), suffix.size(), suffix) != 0)
                continue;
            const std::string stem = image.substr(0, image.size() - suffix.size());
            if (stem.find(token) == std::string::npos) {
                const std::string last = token.substr(token.rfind('_') + 1);
                if (last.size() < 4 || stem.find(last) == std::string::npos) continue;
            }
            std::string kit_name;
            for (const kit& k : g_kits) {
                if (stem.size() > k.name.size() + 1 &&
                    stem[stem.size() - k.name.size() - 1] == '_' &&
                    stem.compare(stem.size() - k.name.size(), k.name.size(), k.name) == 0) {
                    kit_name = k.name;
                    break;
                }
            }
            if (kit_name.empty()) continue;
            auto& list = g_skin_pairs[2 * 1000 + index];
            bool duplicate = false;
            for (const skin_pair& existing : list) {
                if (existing.name == kit_name) {
                    duplicate = true;
                    break;
                }
            }
            int glove_kit = 0;
            const auto glove_kit_it = kit_by_name.find(kit_name);
            glove_kit = glove_kit_it != kit_by_name.end() ? glove_kit_it->second
                                                          : kit_id_for_token(kit_name.c_str());
            if (!duplicate && glove_kit > 0) list.push_back(skin_pair{glove_kit, kit_name, image});
        }
    }

    int pairs = 0;
    int per_category[3] = { 0, 0, 0 };
    for (const auto& kv : g_skin_pairs) {
        pairs += static_cast<int>(kv.second.size());
        per_category[kv.first / 1000] += static_cast<int>(kv.second.size());
    }
    log::write("econ: %d exact skin pairs (guns=%d knives=%d gloves=%d) items=%d light=%d "
               "defs g/k/gl=%d/%d/%d",
               pairs, per_category[0], per_category[1], per_category[2],
               static_cast<int>(g_skin_pairs.size()), previews, weapon_count(), knife_count(),
               glove_count());
    return true;
}

int skins_ready() {
    build_skin_index();
    return g_skins_built ? 1 : 0;
}

int skin_count(int category, int item) {
    build_skin_index();
    const auto it = g_skin_pairs.find(category * 1000 + item);
    return it == g_skin_pairs.end() ? 0 : static_cast<int>(it->second.size());
}

int skin_kit(int category, int item, int slot) {
    build_skin_index();
    const auto it = g_skin_pairs.find(category * 1000 + item);
    if (it == g_skin_pairs.end() || slot < 0 || slot >= static_cast<int>(it->second.size()))
        return 0;
    return it->second[static_cast<std::size_t>(slot)].kit;
}

const char* skin_name(int category, int item, int slot) {
    build_skin_index();
    const auto it = g_skin_pairs.find(category * 1000 + item);
    if (it == g_skin_pairs.end() || slot < 0 || slot >= static_cast<int>(it->second.size()))
        return "";
    return it->second[static_cast<std::size_t>(slot)].name.c_str();
}

const char* skin_image(int category, int item, int slot) {
    build_skin_index();
    const auto it = g_skin_pairs.find(category * 1000 + item);
    if (it == g_skin_pairs.end() || slot < 0 || slot >= static_cast<int>(it->second.size()))
        return "";
    return it->second[static_cast<std::size_t>(slot)].image.c_str();
}

}
