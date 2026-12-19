METROID FUSION — WINDOWS x64 / EUROPE BUILD KIT
================================================

IMPORTANT
---------
This is a build helper, NOT a precompiled mf.exe. The source can be built for
Windows, but this archive does not contain a Windows executable. The build
must run on a Windows PC with the MSYS2 UCRT64 toolchain and an internet
connection so CMake can download SDL3 and Dear ImGui.

1) INSTALL MSYS2
----------------
Install MSYS2 from its official site:
https://www.msys2.org/

Open the terminal named "MSYS2 UCRT64". Update the package database and base
system as MSYS2 requests (you may need to close and reopen the terminal after
an update), then install the build tools:

  pacman -Syu
  pacman -S --needed git mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-python

2) BUILD
--------
Extract this source folder. In the MSYS2 UCRT64 terminal, change directory to
the extracted folder (the one containing CMakeLists.txt and this script), then run:

  bash Build-EU-Windows.sh

The script fixes MF_HOST=sdl and MF_REGION=eu, uses the UCRT64 GCC toolchain,
and builds with Ninja. It asks CMake to build SDL3 statically to avoid needing
SDL3.dll beside the game executable.

3) OUTPUT
---------
On success, the executable will be:

  build-eu-windows/mf.exe

Common MinGW runtime DLLs are copied beside it when present. Keep the whole
build-eu-windows folder together when moving the game to another PC.

4) YOUR EUROPEAN ROM
--------------------
The ROM is NOT included. Put your own European Metroid Fusion ROM beside
mf.exe and name it mf_eu.gba, or launch mf.exe and choose the ROM in its file
picker.

The expected EU ROM SHA-1 recorded by this source is:

  cc46d54b70c1ee38c856ee6e58ec712136763389

This build does not require a GBA BIOS or an emulator.

NOTES ABOUT VERIFICATION
------------------------
The Linux headless EU target from this exact source archive was successfully
compiled in the preparation environment. Its frame-pacing tests passed, and
its smoke test correctly rejected an invalid zero-filled ROM. That is useful
validation of the EU core, but it is NOT a Windows GUI build and does not
replace testing the resulting mf.exe on Windows.

Build instructions follow the project's own CMake configuration and MSYS2's
current UCRT64 package naming. Windows execution of this helper has not been
verified in this preparation environment.
