@echo off
setlocal EnableExtensions
title Path Explorer - Build and Run
cd /d "%~dp0"

rem ---- Use the MSYS2 UCRT64 toolchain if it is installed ----
if exist "C:\msys64\ucrt64\bin\g++.exe" set "PATH=C:\msys64\ucrt64\bin;%PATH%"

where cmake >nul 2>nul || goto :missing
where ninja >nul 2>nul || goto :missing
where g++   >nul 2>nul || goto :missing

rem ---- Fresh build folder (the zipped "build" folder is tied to another PC) ----
set "BUILD=build_game"

cmake -S . -B "%BUILD%" -G Ninja -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 (
    echo.
    echo Configure failed - deleting old cache and retrying once...
    rmdir /s /q "%BUILD%"
    cmake -S . -B "%BUILD%" -G Ninja -DCMAKE_BUILD_TYPE=Release
    if errorlevel 1 goto :fail
)

cmake --build "%BUILD%"
if errorlevel 1 goto :fail

rem ---- Copy raylib/runtime DLLs next to the exe if the compiler folder has them ----
for /f "delims=" %%I in ('where g++') do (
    set "GCCDIR=%%~dpI"
    goto :copydlls
)
:copydlls
for %%D in (libraylib.dll libstdc++-6.dll libgcc_s_seh-1.dll libwinpthread-1.dll) do (
    if exist "%GCCDIR%%%D" copy /y "%GCCDIR%%%D" "%BUILD%\" >nul
)

rem ---- Run the game from the folder that holds the assets ----
cd /d "%~dp0%BUILD%"
PathExplorer.exe
if errorlevel 1 (
    echo.
    echo The game closed with error code %errorlevel%.
    pause
)
exit /b 0

:missing
echo.
echo CMake, Ninja or g++ was not found.
echo Install MSYS2 from https://www.msys2.org, open "MSYS2 UCRT64" and run:
echo     pacman -S mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-raylib
echo Then run this file again.
pause
exit /b 1

:fail
echo.
echo Build failed. Read the messages above for the first error.
pause
exit /b 1
