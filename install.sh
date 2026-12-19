#!/bin/bash
# Optional offline install from a checkout. For the standalone ZIP, use Finder.
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }

[[ $(uname -s) == Darwin ]] || fail "Kanata WG9 requires macOS."
[[ $(uname -m) == arm64 || $(sysctl -n hw.optional.arm64 2>/dev/null || true) == 1 ]] || fail "This build requires Apple silicon."
version=$(sw_vers -productVersion)
IFS=. read -r major minor patch <<< "$version"
if (( major < 27 || (major == 27 && ${minor:-0} < 3) )); then
    fail "This build targets macOS 27.3 or later. Your Mac runs $version."
fi

app="Kanata WG9.app"
source_app="$(cd "$(dirname "$0")" && pwd)/$app"
destination="${INSTALL_DIR:-/Applications}"
[[ -x "$source_app/Contents/MacOS/Kanata" ]] || fail "Run install.sh from a complete copy of the repository."
[[ -d "$destination" && -w "$destination" ]] || fail "Can't write to $destination. Use Finder to copy the app."
if [[ -e "$destination/$app" || -L "$destination/$app" ]]; then
    fail "$destination/$app already exists. Quit the app and use Finder to replace it."
fi

stage=$(mktemp -d "$destination/.kanata-wg9.XXXXXXXX")
trap 'rm -rf "$stage"' EXIT
ditto "$source_app" "$stage/$app"
codesign --verify --deep --strict "$stage/$app"
mv -n "$stage/$app" "$destination/"
[[ ! -e "$stage/$app" ]] || fail "Could not install $app. Check $destination."
printf 'Installed %s/%s. Open it in Finder and follow the first launch steps in README.md.\n' "$destination" "$app"
