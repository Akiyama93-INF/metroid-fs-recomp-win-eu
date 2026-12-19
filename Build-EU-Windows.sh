#!/usr/bin/env bash
# Build the native Windows x64 version of Metroid Fusion, Europe region.
# Run from an MSYS2 UCRT64 terminal after installing the packages in README-Windows-EU.txt.
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$ROOT/build-eu-windows"

if [[ "${MSYSTEM:-}" != "UCRT64" ]]; then
  echo "ERROR: Open the MSYS2 UCRT64 terminal before running this script." >&2
  echo "Current MSYSTEM: ${MSYSTEM:-not set}" >&2
  exit 1
fi

for tool in cmake ninja gcc g++ python git; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "ERROR: '$tool' is missing. Install the tools listed in README-Windows-EU.txt." >&2
    exit 1
  fi
done

printf '\n=== Metroid Fusion — Windows x64 / Europe ===\n'
printf 'Source: %s\nBuild:  %s\n\n' "$ROOT" "$BUILD_DIR"
printf 'Compiler: '; gcc --version | head -n 1
printf 'CMake:    '; cmake --version | head -n 1
printf 'Python:   '; python --version

CMAKE_ROOT="$ROOT"
CMAKE_BUILD_DIR="$BUILD_DIR"
CMAKE_CC="$(command -v gcc)"
CMAKE_CXX="$(command -v g++)"
if command -v cygpath >/dev/null 2>&1; then
  CMAKE_ROOT="$(cygpath -m "$ROOT")"
  CMAKE_BUILD_DIR="$(cygpath -m "$BUILD_DIR")"
  CMAKE_CC="$(cygpath -m "$CMAKE_CC")"
  CMAKE_CXX="$(cygpath -m "$CMAKE_CXX")"
fi

cmake -S "$CMAKE_ROOT" -B "$CMAKE_BUILD_DIR" -G Ninja \
  -DMF_HOST=sdl \
  -DMF_REGION=eu \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER="$CMAKE_CC" \
  -DCMAKE_CXX_COMPILER="$CMAKE_CXX" \
  -DSDL_SHARED=OFF \
  -DSDL_STATIC=ON \
  -DSDL_TESTS=OFF \
  -DSDL_EXAMPLES=OFF

cmake --build "$CMAKE_BUILD_DIR" --parallel 4

EXE="$BUILD_DIR/mf.exe"
if [[ ! -f "$EXE" ]]; then
  echo "ERROR: Build finished but mf.exe was not found at: $EXE" >&2
  exit 1
fi

# Copy required MinGW runtime DLLs beside the executable so the folder runs
# on another Windows PC without MSYS2 installed.
MINGW_BIN="$(dirname -- "$(command -v gcc)")"
for dll in libgcc_s_seh-1.dll libstdc++-6.dll libwinpthread-1.dll libgomp-1.dll; do
  if [[ -f "$MINGW_BIN/$dll" ]]; then
    cp -f "$MINGW_BIN/$dll" "$BUILD_DIR/"
  fi
done
if command -v objdump >/dev/null 2>&1; then
  while IFS= read -r dll; do
    dll="${dll//$'\r'/}"
    if [[ -n "$dll" && -f "$MINGW_BIN/$dll" ]]; then
      cp -f "$MINGW_BIN/$dll" "$BUILD_DIR/"
    fi
  done < <(objdump -p "$EXE" | awk '/DLL Name:/ {print $3}')
fi

printf '\nSUCCESS: Windows EU build created at:\n%s\n' "$EXE"
printf '\nPlace your own European ROM beside mf.exe as mf_eu.gba, or open mf.exe and use its file picker.\n'
printf 'Expected ROM SHA-1: cc46d54b70c1ee38c856ee6e58ec712136763389\n'
