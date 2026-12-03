#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

mkdir -p dist
x86_64-w64-mingw32-g++ -O2 -Wall -Wextra -static -static-libgcc \
    -static-libstdc++ -o dist/helloworld_Karim_Assi.exe \
    src/helloworld_windows.cpp
wixl --arch x64 -o dist/helloworld_Karim_Assi.msi \
    packaging/windows/helloworld.wxs
msiinfo export dist/helloworld_Karim_Assi.msi Property
msiinfo export dist/helloworld_Karim_Assi.msi File
