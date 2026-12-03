#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

mkdir -p dist
rm -f dist/source.zip
zip -q -r dist/source.zip \
    src docs packaging scripts README.md WINDOWS_PROOF_STEPS.md \
    LINUX_PROOF_STEPS.md .gitignore \
    -x '*/.DS_Store'
unzip -l dist/source.zip
