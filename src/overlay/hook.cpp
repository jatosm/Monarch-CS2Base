#include "overlay/hook.h"

#include "core/detour.h"
#include "core/log.h"
#include "core/pattern.h"
#include "features/skins/skins.h"
#include "features/combat/combat.h"
#include "features/combat/penetration.h"
#include "features/hud/hud.h"
#include "features/misc/deatheffect.h"
#include "features/misc/skybox.h"
#include "features/misc/tracer.h"
#include "features/visuals/visuals.h"
#include "overlay/weather.h"
#include "menu/menu.h"
#include "menu/fonts.hpp"
#include "menu/ui/ui.hpp"

#include "imgui.h"
#include "imgui_impl_dx11.h"
#include "imgui_impl_win32.h"

#include <d3d11.h>
#include <dxgi.h>
#include <windows.h>

extern IMGUI_IMPL_API LRESULT ImGui_ImplWin32_WndProcHandler(HWND hwnd, UINT msg, WPARAM wp,
                                                            LPARAM lp);

namespace vsp::internal {

namespace {

using present_fn = HRESULT(WINAPI*)(IDXGISwapChain*, UINT, UINT);
using resize_fn = HRESULT(WINAPI*)(IDXGISwapChain*, UINT, UINT, UINT, DXGI_FORMAT, UINT);

present_fn g_present = nullptr;
resize_fn g_resize = nullptr;

using frame_stage_fn = void(__fastcall*)(void*, int);
frame_stage_fn g_frame_stage_original = nullptr;

void __fastcall frame_stage_hook(void* self, int stage) {
    if (g_frame_stage_original) g_frame_stage_original(self, stage);
    vsp::skins::frame_stage(stage);
}

ID3D11Device* g_device = nullptr;
ID3D11DeviceContext* g_context = nullptr;
ID3D11RenderTargetView* g_target = nullptr;
HWND g_hwnd = nullptr;
WNDPROC g_wndproc = nullptr;
bool g_ready = false;
bool g_open = true;

void create_target(IDXGISwapChain* swap) {
    ID3D11Texture2D* back = nullptr;
    if (SUCCEEDED(swap->GetBuffer(0, __uuidof(ID3D11Texture2D), reinterpret_cast<void**>(&back))) &&
        back) {
        const HRESULT result = g_device->CreateRenderTargetView(back, nullptr, &g_target);
        log::write("render target %s (hr=0x%08lX)", SUCCEEDED(result) ? "created" : "failed",
                   result);
        back->Release();
    } else {
        log::write("swapchain GetBuffer failed");
    }
}

LRESULT CALLBACK wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {

    const bool handled = ImGui_ImplWin32_WndProcHandler(hwnd, msg, wp, lp) != 0;
    if (g_open) {

        if (msg == WM_MOUSEMOVE || msg == WM_LBUTTONDOWN || msg == WM_LBUTTONUP ||
            msg == WM_RBUTTONDOWN || msg == WM_RBUTTONUP || msg == WM_MOUSEWHEEL)
            ::ClipCursor(nullptr);
        if (msg == WM_INPUT) return 1;
        if (handled) return 1;
    }
    return CallWindowProcW(g_wndproc, hwnd, msg, wp, lp);
}

void init_ui(IDXGISwapChain* swap) {
    if (g_ready) return;
    log::write("init_ui: swapchain=%p", swap);

    const HRESULT device_result =
        swap->GetDevice(__uuidof(ID3D11Device), reinterpret_cast<void**>(&g_device));
    if (FAILED(device_result) || !g_device) {
        log::write("init_ui: GetDevice failed hr=0x%08lX", device_result);
        return;
    }
    g_device->GetImmediateContext(&g_context);

    DXGI_SWAP_CHAIN_DESC desc{};
    swap->GetDesc(&desc);
    g_hwnd = desc.OutputWindow;
    log::write("init_ui: device=%p context=%p hwnd=%p buffer=%lux%lu", g_device, g_context,
               g_hwnd, desc.BufferDesc.Width, desc.BufferDesc.Height);
    create_target(swap);

    ImGui::CreateContext();
    ImGuiIO& io = ImGui::GetIO();
    io.IniFilename = nullptr;
    io.LogFilename = nullptr;
    ImGui::StyleColorsDark();
    if (swap) {
        swap->GetDevice(__uuidof(ID3D11Device), reinterpret_cast<void**>(&ui::app.device));
        ui::app.swap_chain = swap;
    }
    ::ui::load_fonts();
    ui::menu::load_fonts();
    ImGui_ImplWin32_Init(g_hwnd);
    ImGui_ImplDX11_Init(g_device, g_context);

    g_wndproc = reinterpret_cast<WNDPROC>(
        SetWindowLongPtrW(g_hwnd, GWLP_WNDPROC, reinterpret_cast<LONG_PTR>(wndproc)));
    if (!g_wndproc) log::write("init_ui: SetWindowLongPtrW failed: %s", log::error(GetLastError()));

    ui::menu::request_focus();
    g_ready = true;
    log::write("init_ui: ready (previous wndproc=%p), menu visible by default, INSERT toggles",
               g_wndproc);
}

HRESULT WINAPI present(IDXGISwapChain* swap, UINT sync, UINT flags) {
    if (!g_ready) init_ui(swap);

    static unsigned long frames = 0;
    if (g_ready) {
        if (!g_target) create_target(swap);

        if (GetAsyncKeyState(VK_INSERT) & 1) {
            g_open = !g_open;
            if (g_open) ui::menu::request_focus();
            log::write("menu %s", g_open ? "opened" : "closed");
        }

        const bool trace = frames < 3;
        if (trace) log::write("present: frame %lu begin", frames);

        ImGui_ImplDX11_NewFrame();
        ImGui_ImplWin32_NewFrame();
        ImGui::GetIO().MouseDrawCursor = g_open;
        if (g_open) ::ClipCursor(nullptr);
        ImGui::NewFrame();

        if (g_open) {
            RECT client{};
            GetClientRect(g_hwnd, &client);
            const float screenw = static_cast<float>(client.right);
            const float screenh = static_cast<float>(client.bottom);
            const ImVec2 frame = ui::menu::size( );
            const float width = frame.x;
            const float height = frame.y;
            const float x = (screenw - width) * 0.5f;
            const float y = (screenh - height) * 0.5f;
            ui::menu::draw(ImVec2(x < 0.0f ? 0.0f : x, y < 0.0f ? 0.0f : y),
                           ImVec2(width, height));
        }

        if (trace) log::write("present: frame %lu menu done", frames);

        vsp::misc::update_skybox();
        if (trace) log::write("present: frame %lu skybox done", frames);
        visuals::render();
        if (trace) log::write("present: frame %lu visuals done", frames);

        vsp::weather::render();
        vsp::tracer::render();
        vsp::death_effect::render();
        vsp::hud::render(g_open);
        vsp::combat::penetration::tick(g_open);
        if (trace) log::write("present: frame %lu hud+pen done", frames);
        combat::render(g_open);
        if (trace) log::write("present: frame %lu combat done", frames);

        ImGui::Render();
        if (g_target) {
            g_context->OMSetRenderTargets(1, &g_target, nullptr);
            ImGui_ImplDX11_RenderDrawData(ImGui::GetDrawData());
        }

        if (frames == 0) log::write("present: first frame drawn");
        if (trace) log::write("present: frame %lu drawn", frames);
        ++frames;
    }

    return g_present(swap, sync, flags);
}

HRESULT WINAPI resize(IDXGISwapChain* swap, UINT width, UINT height, UINT count, DXGI_FORMAT format,
                      UINT flags) {
    log::write("resize: %ux%u", width, height);
    if (g_target) {
        g_target->Release();
        g_target = nullptr;
    }
    const HRESULT result = g_resize(swap, width, height, count, format, flags);
    if (g_ready) create_target(swap);
    return result;
}

}

bool install() {
    if (g_present) return true;
    log::write("install: begin");

    WNDCLASSEXW wc{ sizeof(wc) };
    wc.lpfnWndProc = DefWindowProcW;
    wc.hInstance = GetModuleHandleW(nullptr);
    wc.lpszClassName = L"monarchboot";
    if (!RegisterClassExW(&wc) && GetLastError() != ERROR_CLASS_ALREADY_EXISTS)
        log::write("install: RegisterClassExW failed: %s", log::error(GetLastError()));

    HWND probe = CreateWindowExW(0, wc.lpszClassName, L"", WS_OVERLAPPEDWINDOW, 0, 0, 100, 100,
                                 nullptr, nullptr, wc.hInstance, nullptr);
    if (!probe) {
        log::write("install: CreateWindowExW failed: %s", log::error(GetLastError()));
        return false;
    }
    log::write("install: probe window=%p", probe);

    DXGI_SWAP_CHAIN_DESC sd{};
    sd.BufferCount = 1;
    sd.BufferDesc.Format = DXGI_FORMAT_R8G8B8A8_UNORM;
    sd.BufferUsage = DXGI_USAGE_RENDER_TARGET_OUTPUT;
    sd.OutputWindow = probe;
    sd.SampleDesc.Count = 1;
    sd.Windowed = TRUE;
    sd.SwapEffect = DXGI_SWAP_EFFECT_DISCARD;

    ID3D11Device* device = nullptr;
    ID3D11DeviceContext* context = nullptr;
    IDXGISwapChain* swap = nullptr;
    D3D_FEATURE_LEVEL level{};
    HRESULT created =
        D3D11CreateDeviceAndSwapChain(nullptr, D3D_DRIVER_TYPE_HARDWARE, nullptr, 0, nullptr, 0,
                                      D3D11_SDK_VERSION, &sd, &swap, &device, &level, &context);
    if (FAILED(created) || !swap) {
        log::write("install: hardware device failed hr=0x%08lX, trying WARP", created);
        created = D3D11CreateDeviceAndSwapChain(nullptr, D3D_DRIVER_TYPE_WARP, nullptr, 0,
                                                nullptr, 0, D3D11_SDK_VERSION, &sd, &swap,
                                                &device, &level, &context);
    }
    if (FAILED(created) || !swap) {
        log::write("install: D3D11CreateDeviceAndSwapChain failed hr=0x%08lX", created);
        DestroyWindow(probe);
        return false;
    }
    log::write("install: probe device=%p swapchain=%p", device, swap);

    void** table = *reinterpret_cast<void***>(swap);
    DWORD protection = 0;
    if (!VirtualProtect(table, 16 * sizeof(void*), PAGE_READWRITE, &protection)) {
        log::write("install: VirtualProtect failed: %s", log::error(GetLastError()));
    } else {
        g_present = reinterpret_cast<present_fn>(table[8]);
        g_resize = reinterpret_cast<resize_fn>(table[13]);
        log::write("install: original present=%p resize=%p", g_present, g_resize);
        table[8] = reinterpret_cast<void*>(&present);
        table[13] = reinterpret_cast<void*>(&resize);
        DWORD ignored = 0;
        VirtualProtect(table, 16 * sizeof(void*), protection, &ignored);
        log::write("install: vtable patched");
    }

    swap->Release();
    context->Release();
    device->Release();
    DestroyWindow(probe);
    UnregisterClassW(wc.lpszClassName, wc.hInstance);

    const std::uintptr_t frame_stage = pattern::find(
        "client.dll", "48 89 5C 24 ?? 48 89 6C 24 ?? 57 48 83 EC ?? 48 8B F9 33 ED 48 8B 89");
    if (frame_stage) {
        void* original = nullptr;
        if (detour::install(reinterpret_cast<void*>(frame_stage),
                            reinterpret_cast<void*>(&frame_stage_hook), &original)) {
            g_frame_stage_original = reinterpret_cast<frame_stage_fn>(original);
            vsp::skins::set_frame_stage_hook(true);
            log::write("install: frame stage notify hooked at %p",
                       reinterpret_cast<void*>(frame_stage));
        } else {
            log::write("install: frame stage notify detour refused");
        }
    } else {
        log::write("install: frame stage notify pattern not found");
    }

    log::write("install: %s", g_present ? "done" : "failed");
    return g_present != nullptr;
}

}
