@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
cd /d "%~dp0"
if not exist build\objinject mkdir build\objinject
cl /nologo /std:c++20 /EHsc /O2 /MD /I src ^
  src\app\injector\main.cpp src\app\injector\process.cpp src\app\injector\loader.cpp src\core\log.cpp ^
  /Fo:build\objinject\ /link /SUBSYSTEM:CONSOLE advapi32.lib shell32.lib /OUT:build\monarchinject.exe
