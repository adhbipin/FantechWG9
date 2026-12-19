# Contributing to Kanata WG9

## Report a problem or request a feature

[Search existing issues](https://github.com/adhbipin/FantechWG9/issues) or [open a new issue](https://github.com/adhbipin/FantechWG9/issues/new). For a bug, include your Mac chip, macOS version, Kanata WG9 version, the steps you tried, what you expected and what happened. For connection problems, include the firmware ID from **Receiver details** if available. Remove personal information from screenshots.

Documentation, installer and packaging improvements are welcome. The repository contains a prebuilt app. It doesn’t include the Swift source or an Xcode project.

## Test the installer

Most users should follow the [Finder installation guide](README.md#install). From a complete checkout, `./install.sh` copies the included app to `/Applications` without downloading anything. It stops if a copy already exists. To test it in a temporary folder on a compatible Mac, run the following commands from the repository root.

```sh
test_dir=$(mktemp -d)
INSTALL_DIR="$test_dir" ./install.sh
codesign --verify --deep --strict "$test_dir/Kanata WG9.app"
```

A second run with the same destination should refuse to overwrite the first copy.

## Package a release

1. Check the signed app’s version in `Contents/Info.plist`. Confirm the architecture with `file "Kanata WG9.app/Contents/MacOS/Kanata"` and the deployment target with `vtool -show-build "Kanata WG9.app/Contents/MacOS/Kanata"`. Update the compatibility notes, installer and changelog together.
2. Run `./scripts/package.sh` on macOS. It verifies the signature before and after extraction, checks the executable and compares the extracted files with the original.
3. Open a fresh copy from `build/Kanata-WG9.zip`. Check **Refresh** with one receiver connected, then check the performance controls, timing test and button map.
4. Push the reviewed commit and a new version tag, for example `v1.2.0`. The [release workflow](.github/workflows/release.yml) publishes the ZIP and its SHA-256 checksum. Keep the asset names stable so the README download links work.
5. Test both public links and verify the downloaded ZIP using the README instructions.
