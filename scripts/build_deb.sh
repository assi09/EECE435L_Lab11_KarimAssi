#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

mkdir -p build/debian/DEBIAN build/debian/usr/local/bin \
    build/debian/usr/share/doc/helloworld-karim-assi dist
gcc -O2 -Wall -Wextra -o build/debian/usr/local/bin/helloworld src/helloworld.c
cp packaging/debian/control build/debian/DEBIAN/control
cp README.md docs/help.txt docs/user_guide.txt \
    build/debian/usr/share/doc/helloworld-karim-assi/
chmod 755 build/debian/usr/local/bin/helloworld
dpkg-deb --build --root-owner-group build/debian \
    dist/helloworld_Karim_Assi_1.0_amd64.deb
dpkg-deb --info dist/helloworld_Karim_Assi_1.0_amd64.deb
dpkg-deb --contents dist/helloworld_Karim_Assi_1.0_amd64.deb
