#include "features/misc/skybox.h"

#include "core/addresses.h"
#include "core/detour.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/visuals/materials.h"
#include "features/visuals/visuals.h"

#include <windows.h>

#include <cstdio>
#include <cstring>
#include <string>

namespace vsp::misc {

namespace {

using draw_fn = void(__fastcall*)(std::uintptr_t self, std::uintptr_t a2, std::uintptr_t mesh_array,
                                  int mesh_count, int a5, std::uintptr_t a6, std::uintptr_t a7,
                                  std::uintptr_t a8);

draw_fn g_original = nullptr;
bool g_attempted = false;

constexpr std::uintptr_t k_material_binding = 0xD0;
constexpr std::uintptr_t k_sky_color = 0xE8;

const char* const k_names[] = {"Map default", "Vertigo", "Mirage", "Dust 2", "Nuke", "Anubis",
                               "Overpass",    "Train",   "Office", "Cloudy", "Sunset"};

const char* const k_paths[] = {
    "",
    "materials/skybox/sky_de_vertigo_exr_c70a3937.vtex",
    "materials/skybox/sky_de_mirage_exr_71e5f2a1.vtex",
    "materials/skybox/sky_de_dust2_exr_908a35ba.vtex",
    "materials/skybox/sky_de_nuke_exr_f04e84b2.vtex",
    "materials/skybox/sky_de_annubis_exr_2c5e0b53.vtex",
    "materials/skybox/sky_de_overpass_01_exr_f8534391.vtex",
    "materials/skybox/sky_de_train03_exr_4fdb8a38.vtex",
    "materials/skybox/sky_cs_office_45_0_exr_d0152542.vtex",
    "materials/skybox/sky_csgo_cloudy01_cube_pfm_f9a0b177.vtex",
    "materials/skybox/tests/src/lightingtest_sky_sunset_light_exr_f7b19a45.vtex",
};

constexpr int k_skybox_count = static_cast<int>(sizeof(k_names) / sizeof(k_names[0]));
static_assert(sizeof(k_names) / sizeof(k_names[0]) == sizeof(k_paths) / sizeof(k_paths[0]));

std::uintptr_t g_binding = 0;
std::uintptr_t g_original_material = 0;
std::uintptr_t g_descriptor = 0;
float g_original_color[3]{};
bool g_tinted = false;

std::uintptr_t g_custom_material = 0;
int g_loaded_index = -1;
std::uintptr_t g_materials[k_skybox_count]{};
int g_attempts = 0;
std::uint64_t g_retry_at = 0;

std::uint32_t hash_path(const char* text) {
    std::uint32_t hash = 2166136261u;
    while (*text) {
        hash ^= static_cast<unsigned char>(*text++);
        hash *= 16777619u;
    }
    return hash;
}

using init_buffer_fn = void(__fastcall*)(void*, const char*);
using precache_fn = void(__fastcall*)(std::uintptr_t, void*, const char*);
using create_interface_fn = void*(__cdecl*)(const char*, int*);
using texture_binding_fn = std::uintptr_t(__fastcall*)(std::uintptr_t, void*, long long);

struct path_buffer {
    std::uint32_t unknown1 = 0;
    std::uint32_t unknown2 = 0xc00000c8;
    union {
        std::uintptr_t pointer;
        std::uint8_t data[0xc8];
    };
    std::uintptr_t unknown3 = 0;
    std::uintptr_t unknown4 = 0;
};

std::uintptr_t resource_system() {
    static std::uintptr_t cached = 0;
    static bool tried = false;
    if (tried) return cached;
    tried = true;

    HMODULE module = GetModuleHandleA("resourcesystem.dll");
    if (!module) {
        log::write("skybox: resourcesystem.dll missing");
        return 0;
    }
    const auto create =
        reinterpret_cast<create_interface_fn>(GetProcAddress(module, "CreateInterface"));
    if (create) cached = reinterpret_cast<std::uintptr_t>(create("ResourceSystem013", nullptr));
    if (!cached) log::write("skybox: ResourceSystem013 interface not found");
    return cached;
}

bool valid_skybox_path(const char* path) {
    if (!path || !*path) return false;
    if (std::strncmp(path, "materials/skybox/", 17) != 0) return false;
    const std::size_t length = std::strlen(path);
    return length > 5 && std::strcmp(path + length - 5, ".vtex") == 0;
}

std::uintptr_t precache_texture(const char* path) {
    if (!valid_skybox_path(path)) {
        log::write("skybox: refusing unsafe texture path %s", path ? path : "(null)");
        return 0;
    }
    const std::uintptr_t system = resource_system();
    if (!system) return 0;
    if (!pattern::module_base("client.dll") || !pattern::module_base("resourcesystem.dll"))
        return 0;

    const auto init =
        reinterpret_cast<init_buffer_fn>(pattern::find("client.dll", addr::initpathbuffer));
    const auto precache = reinterpret_cast<precache_fn>(
        pattern::find("resourcesystem.dll", addr::precacheresource));
    if (!init || !precache) {
        log::write("skybox: precache signatures not found (init=%p precache=%p)",
                   reinterpret_cast<void*>(init), reinterpret_cast<void*>(precache));
        return 0;
    }

    path_buffer buffer{};
    init(&buffer, path);
    buffer.unknown4 = 'xetv';
    precache(system, &buffer, "");

    init(&buffer, path);
    buffer.unknown4 = 'xetv';

    void** vtable = *reinterpret_cast<void***>(system);
    if (!vtable || !vtable[79]) return 0;
    const std::uintptr_t binding =
        reinterpret_cast<texture_binding_fn>(vtable[79])(system, &buffer, 0);
    const std::uintptr_t texture = binding ? visuals::rd<std::uintptr_t>(binding) : 0;
    if (!texture) log::write("skybox: texture %s did not precache", path);
    return texture;
}

std::uintptr_t build_skybox_material(int index) {
    if (index <= 0 || index >= k_skybox_count) return 0;

    const char* path = k_paths[index];

    if (!precache_texture(path)) {
        log::write("skybox: %s did not precache, not creating a material", path);
        return 0;
    }
    const std::string source =
        "<!-- kv3 encoding:text:version{e21c7f3c-8a33-41c5-9977-a76d3a32aa0d} "
        "format:generic:version{7412167c-06e9-4698-aff2-e63eb59037e7} -->\n"
        "{\n"
        "\tShader = \"sky.vfx\"\n"
        "\tg_flBrightnessExposureBias = 0.0\n"
        "\tg_flRenderOnlyExposureBias = 0.0\n"
        "\tSkyTexture = resource:\"" +
        std::string(path) +
        "\"\n"
        "\tg_tSkyTexture = resource:\"" +
        std::string(path) +
        "\"\n"
        "}\n";

    char name[96];
    std::snprintf(name, sizeof(name), "materials/dev/monarch_skybox_%08x.vmat",
                  hash_path(path));

    const std::uintptr_t material = materials::create_from_source(source.c_str(), name);
    if (!material) {
        log::write("skybox: material creation failed for %s", path);
        return 0;
    }
    log::write("skybox: material %s -> %p", name, reinterpret_cast<void*>(material));
    return material;
}

void draw_body(std::uintptr_t self, std::uintptr_t a2, std::uintptr_t mesh_array, int mesh_count,
               int a5, std::uintptr_t a6, std::uintptr_t a7, std::uintptr_t a8) {
    g_binding = 0;
    g_original_material = 0;
    g_descriptor = 0;
    g_tinted = false;

    const visuals::world_settings& world = visuals::cfg().world;
    if (mesh_array && mesh_count > 0) {

        const std::uintptr_t descriptor =
            visuals::rd<std::uintptr_t>(mesh_array + static_cast<std::size_t>(mesh_count) * 0x70 -
                                        0x58);
        if (descriptor > 0x10000) {
            if (g_custom_material) {
                const std::uintptr_t binding =
                    visuals::rd<std::uintptr_t>(descriptor + k_material_binding);
                const std::uintptr_t material = binding ? visuals::rd<std::uintptr_t>(binding) : 0;
                if (binding && material) {
                    if (visuals::write_bytes(binding, &g_custom_material,
                                             sizeof(g_custom_material))) {
                        g_binding = binding;
                        g_original_material = material;
                    }
                }
            }

            if (world.skybox) {
                float original[3]{};
                if (visuals::safe_copy(original, descriptor + k_sky_color, sizeof(original))) {
                    const float replacement[3] = {
                        static_cast<float>(world.skybox_color & 0xFF) / 255.0f,
                        static_cast<float>((world.skybox_color >> 8) & 0xFF) / 255.0f,
                        static_cast<float>((world.skybox_color >> 16) & 0xFF) / 255.0f,
                    };
                    if (visuals::write_bytes(descriptor + k_sky_color, replacement,
                                             sizeof(replacement))) {
                        for (int i = 0; i < 3; ++i) g_original_color[i] = original[i];
                        g_descriptor = descriptor;
                        g_tinted = true;
                    }
                }
            }
        }
    }

    g_original(self, a2, mesh_array, mesh_count, a5, a6, a7, a8);

    if (g_binding) {
        visuals::write_bytes(g_binding, &g_original_material, sizeof(g_original_material));
    }
    if (g_tinted && g_descriptor) {
        visuals::write_bytes(g_descriptor + k_sky_color, g_original_color,
                             sizeof(g_original_color));
    }
    g_binding = 0;
    g_original_material = 0;
    g_descriptor = 0;
    g_tinted = false;
}

void __fastcall draw_skybox_array(std::uintptr_t self, std::uintptr_t a2, std::uintptr_t mesh_array,
                                  int mesh_count, int a5, std::uintptr_t a6, std::uintptr_t a7,
                                  std::uintptr_t a8) {
    __try {
        draw_body(self, a2, mesh_array, mesh_count, a5, a6, a7, a8);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        static bool once = false;
        if (!once) {
            once = true;
            log::write("skybox: fault inside draw hook (contained)");
        }
    }
}

std::uintptr_t try_build(int index) {

    __try {
        return build_skybox_material(index);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        log::write("skybox: fault while building material for %s (contained)", k_paths[index]);
        return 0;
    }
}

}

void update_skybox() {
    const visuals::world_settings& world = visuals::cfg().world;
    int want = world.skybox_material;
    if (want < 0 || want >= k_skybox_count) want = 0;
    if (want == g_loaded_index) return;

    if (want <= 0) {
        g_loaded_index = 0;
        g_custom_material = 0;
        g_attempts = 0;
        return;
    }

    if (g_materials[want]) {
        g_custom_material = g_materials[want];
        g_loaded_index = want;
        return;
    }

    const std::uint64_t now = GetTickCount64();
    if (now < g_retry_at) return;

    ++g_attempts;
    g_retry_at = now + 1500;

    const std::uintptr_t material = try_build(want);
    if (material) {
        g_materials[want] = material;
        g_custom_material = material;
        g_loaded_index = want;
        g_attempts = 0;
        return;
    }

    if (g_attempts >= 4) {
        g_loaded_index = want;
        g_custom_material = 0;
        log::write("skybox: giving up on %s after %d attempts", k_paths[want], g_attempts);
    }
}

const char* const* skybox_names() { return k_names; }

int skybox_count() { return k_skybox_count; }

bool install_skybox() {
    if (g_original) return true;
    if (g_attempted) return false;

    const std::uintptr_t target = pattern::find(
        "scenesystem.dll", "scenesystem.dll:45 85 C9 0F 8E ?? ?? ?? ?? 4C 8B DC");
    if (!target) {
        g_attempted = true;
        return false;
    }

    void* original = nullptr;
    if (!detour::install(reinterpret_cast<void*>(target),
                         reinterpret_cast<void*>(&draw_skybox_array), &original)) {
        g_attempted = true;
        return false;
    }

    g_original = reinterpret_cast<draw_fn>(original);
    log::write("skybox: draw hook installed at %p", reinterpret_cast<void*>(target));
    return true;
}

}
