@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
cd /d "%~dp0"
if not exist build\objdll mkdir build\objdll
cl /nologo /std:c++20 /EHsc /O2 /MT /LD /Zc:threadSafeInit- /I src /I src\menu /I src\menu\imgui /DIMGUI_DEFINE_MATH_OPERATORS /DNOMINMAX ^
  src\app\entry.cpp src\overlay\hook.cpp src\core\log.cpp ^
  src\core\pattern.cpp src\core\detour.cpp src\core\cvar.cpp src\core\config.cpp src\features\misc\camera.cpp src\features\misc\sounds.cpp ^
  src\features\hud\hud.cpp src\features\hud\hudsettings.cpp src\features\combat\penetration.cpp src\features\combat\penetrationsettings.cpp src\features\preview\model.cpp src\features\preview\previewasset.cpp src\features\visuals\layout.cpp src\features\misc\effects.cpp src\features\misc\viewmodel.cpp src\features\misc\skybox.cpp src\features\misc\worldcolor.cpp src\features\misc\removals.cpp src\features\misc\tracer.cpp src\features\misc\deatheffect.cpp ^
  src\features\skins\econ.cpp src\features\skins\vpk.cpp src\features\skins\vpkdecode.cpp src\features\skins\skins.cpp ^
  src\features\visuals\visuals.cpp src\features\visuals\box.cpp src\features\visuals\skeleton.cpp ^
  src\features\visuals\health.cpp src\features\visuals\armor.cpp src\features\visuals\name.cpp ^
  src\features\visuals\flags.cpp src\features\visuals\indicators.cpp src\features\visuals\spectator.cpp ^
  src\features\visuals\sound.cpp src\features\visuals\glow.cpp ^
  src\features\visuals\materials.cpp src\features\visuals\chams.cpp src\features\visuals\grenades.cpp ^
  src\features\combat\combat.cpp src\features\combat\aimbot.cpp src\features\combat\triggerbot.cpp ^
  src\overlay\weather.cpp src\menu\menu.cpp src\menu\fonts.cpp src\menu\preview.cpp ^
  src\menu\imgui\imgui.cpp src\menu\imgui\imgui_draw.cpp src\menu\imgui\imgui_tables.cpp src\menu\imgui\imgui_widgets.cpp ^
  src\menu\imgui\imgui_impl_win32.cpp src\menu\imgui\imgui_impl_dx11.cpp ^
  /Fo:build\objdll\ /link /SUBSYSTEM:WINDOWS d3d11.lib dxgi.lib dwmapi.lib windowscodecs.lib ole32.lib shell32.lib /OUT:build\monarch.dll
