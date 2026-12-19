#!/bin/bash
# Package the prebuilt app from the repository root, keeping its signature intact.
set -euo pipefail
cd "$(dirname "$0")/.."

app="Kanata WG9.app"
archive="Kanata-WG9.zip"
mkdir -p build
work=$(mktemp -d build/package.XXXXXXXX)
trap 'rm -rf "$work"' EXIT

codesign --verify --deep --strict "$app"
ditto -c -k --norsrc --noextattr --keepParent "$app" "$work/$archive"
ditto -x -k "$work/$archive" "$work/unpacked"
test -x "$work/unpacked/$app/Contents/MacOS/Kanata"
codesign --verify --deep --strict "$work/unpacked/$app"
diff -r "$app" "$work/unpacked/$app"

(cd "$work" && shasum -a 256 "$archive" > "$archive.sha256")
mv "$work/$archive" "$work/$archive.sha256" build/
(cd build && shasum -a 256 -c "$archive.sha256")
