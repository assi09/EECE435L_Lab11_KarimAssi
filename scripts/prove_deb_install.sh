#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

sh scripts/build_deb.sh
dpkg -i dist/helloworld_Karim_Assi_1.0_amd64.deb
dpkg -l helloworld-karim-assi
helloworld
