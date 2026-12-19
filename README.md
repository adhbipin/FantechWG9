<img align="right" width="88" src="Assets/kanata-wg9.png" alt="Kanata WG9 app icon">

# Fantech Kanata WG9 for macOS

Change your **Fantech WG9** mouse’s DPI stage, polling rate and active profile right on your Mac. I built this unofficial app because I couldn’t find a macOS utility from Fantech for my WG9.

**[Download Kanata WG9 for Mac (.zip)](https://github.com/adhbipin/FantechWG9/releases/latest/download/Kanata-WG9.zip)** · [Release notes](https://github.com/adhbipin/FantechWG9/releases/latest) · [Report a problem](https://github.com/adhbipin/FantechWG9/issues/new)

**You’ll need** an Apple silicon Mac (M-series) running macOS 27.3 or later, a Fantech Kanata Wireless WG9 mouse and its USB receiver. Check your chip and macOS version under **Apple menu → About This Mac**. This build won’t run on Intel Macs.

## Install

1. [Download the ZIP](https://github.com/adhbipin/FantechWG9/releases/latest/download/Kanata-WG9.zip). In **Downloads**, double-click `Kanata-WG9.zip` if your browser hasn’t already unpacked it.
2. Drag **Kanata WG9** into **Applications** and open it from there.
3. If macOS can’t verify the developer, dismiss the alert. This build has an ad hoc signature and hasn’t been notarized by Apple. Only if you trust the download, go to **System Settings → Privacy & Security**, find **Kanata WG9**, click **Open Anyway** and confirm. [Apple’s guide to opening downloaded apps](https://support.apple.com/en-us/102445) explains the warnings.
4. If the app shows **Access needed**, click **Open Input Monitoring**. Enable **Kanata WG9** under **Privacy & Security → [Input Monitoring](https://support.apple.com/guide/mac-help/control-access-to-input-monitoring-on-mac-mchl4cedafb6/mac)**, then quit and reopen the app. It uses this permission to read WG9 settings and measure report timing.

## Connect your mouse

Plug in **one WG9 USB receiver**, click a mouse button to wake the mouse, then click **Refresh** in Kanata WG9. Look for **Connected** and **Settings loaded from the receiver**.

| Tab | What you can do |
| --- | --- |
| **Performance** | Switch between four profiles, select a saved DPI stage and choose 125, 250 or 500 Hz polling. |
| **Timing test** | Click **Run 6-second test** and move the mouse in steady circles. The chart measures the time between USB reports. |
| **Button map** | Check what each button and scroll direction does. Assignments are read-only in this version. |

**Changes apply immediately.** Use **Undo** when available to restore the previous setting. **Live sync** refreshes settings while the app is active.

## Troubleshooting

| What you see | What to try |
| --- | --- |
| **Offline** or **No reply** | Reconnect the receiver, wake the mouse and click **Refresh**. Disconnect any other WG9 receivers. |
| **Unexpected WG9 profile** or disabled controls | Wake the mouse and refresh. If the controls stay locked, include the firmware ID from **Receiver details** in a [bug report](https://github.com/adhbipin/FantechWG9/issues/new). |
| A dash or a `#` in the DPI list | A dash means an empty slot. A `#` means the app doesn’t recognize the DPI value. |
| macOS reports damage or malware | Stop and don’t open the app. Check [Apple’s security guidance](https://support.apple.com/en-us/102445) and report the warning. |

<details>
<summary>Verify the ZIP with SHA-256 (optional)</summary>

Download the [checksum](https://github.com/adhbipin/FantechWG9/releases/latest/download/Kanata-WG9.zip.sha256) alongside the ZIP. With both files in Downloads, run this in Terminal.

```sh
cd ~/Downloads
shasum -a 256 -c Kanata-WG9.zip.sha256
```

Expect `Kanata-WG9.zip: OK`. If the check fails, discard the ZIP.

</details>

<details>
<summary>Update or uninstall</summary>

To update, quit Kanata WG9 and replace the app in **Applications** with the latest download. To uninstall, quit the app and move it to the Trash. You can also turn off its Input Monitoring permission in System Settings.

</details>

## About this project

This repository distributes a prebuilt Mac app. The Swift source and Xcode project aren’t included. Kanata WG9 is an independent project and has no affiliation with or endorsement from Fantech.

[Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [MIT license](LICENSE)
