# Kanata WG9 — Fantech WG9 Configuration for macOS

![macOS](https://img.shields.io/badge/macOS-14.0+-black?logo=apple)
![Version](https://img.shields.io/badge/version-1.1-blue)
![License](https://img.shields.io/badge/license-MIT-green)

A native macOS application to configure your **Fantech WG9 Wireless Gaming Mouse**. Since Fantech doesn't provide an official macOS utility, this app lets you customize DPI, polling rate, button mapping, and more — directly on your Mac.

---

## ✨ Features

- **DPI Configuration** — Set up to 5 DPI levels (100–26,000)
- **Polling Rate** — 125 Hz, 250 Hz, 500 Hz, 1000 Hz
- **Button Remapping** — Customize all 6 buttons
- **LOD (Lift-Off Distance)** — Low / High
- **RGB Lighting** — Effects, colors, speed, brightness
- **Angle Snapping** — On / Off
- **Motion Sync** — On / Off
- **Debounce Time** — Adjustable
- **Profile Management** — Save/load profiles to the mouse onboard memory
- **Live Testing** — Built-in motion test to verify settings

---

## 📥 Installation

### Option 1: Download the App (Recommended)

1. Go to the [**Releases**](https://github.com/YOUR_USERNAME/FantechWG9/releases) page
2. Download the latest `Kanata WG9.app.zip`
3. Unzip and drag `Kanata WG9.app` to your **Applications** folder
4. Right-click the app → **Open** (required on first launch due to unsigned binary)
5. Grant **Input Monitoring** permission when prompted (System Settings → Privacy & Security → Input Monitoring)

### Option 2: Build from Source

> **Note:** Source code is not yet published. The app is distributed as a pre-built binary.

---

## 🚀 Quick Start

1. **Connect** your WG9 USB receiver to your Mac
2. **Wake the mouse** (click any button)
3. **Launch** Kanata WG9
4. Click **Refresh** to detect the mouse
5. **Configure** your settings
6. Click **Apply** to write to the mouse

---

## 🖼️ Screenshots

| Main Window | Settings |
|-------------|----------|
| ![Main](Assets/main.png) | ![Settings](Assets/settings.png) |

*(Add screenshots to `Assets/` folder)*

---

## ⌨️ Supported Devices

- **Fantech WG9** (Wireless Gaming Mouse)
- Works with the **WG9 USB receiver** (2.4 GHz mode)

---

## 🔧 Permissions Required

| Permission | Why |
|------------|-----|
| **Input Monitoring** | Read mouse reports & measure timing during tests |
| **USB Access** | Communicate with the WG9 receiver |

Grant these in **System Settings → Privacy & Security**.

---

## 🐛 Troubleshooting

| Issue | Solution |
|-------|----------|
| "App is damaged / can't be opened" | Right-click → **Open**, or run: `xattr -cr "/Applications/Kanata WG9.app"` |
| Mouse not detected | Ensure receiver is plugged in, mouse is awake, only one receiver connected |
| Settings not applying | Click **Refresh** after waking mouse, then **Apply** again |
| "Unexpected WG9 profile" | Wake mouse, click Refresh, re-select your setting |

---

## 📦 Release Notes

### v1.1 (Current)
- Improved mouse detection reliability
- Added motion sync toggle
- Fixed debounce time handling
- Better error messages

### v1.0
- Initial release
- Full WG9 configuration support

---

## 🤝 Contributing

This project was created because Fantech doesn't offer a macOS configuration tool. Contributions welcome!

- **Bug reports** → [Issues](https://github.com/YOUR_USERNAME/FantechWG9/issues)
- **Feature requests** → [Issues](https://github.com/YOUR_USERNAME/FantechWG9/issues)
- **Pull requests** → Fork, branch, PR

---

## 📄 License

MIT License — feel free to use, modify, and distribute.

---

## ⚠️ Disclaimer

**This is an unofficial, community-made tool.** Not affiliated with or endorsed by Fantech. Use at your own risk. The app communicates directly with the mouse hardware via HID — incorrect settings *could* require a mouse reset.

---

## 🙏 Acknowledgments

- Built with **Swift** & **SwiftUI**
- Inspired by the [Kanata](https://github.com/jtroo/kanata) keyboard remapper
- Fantech WG9 protocol reverse-engineered by the community

---

## 🔗 Links

- [Download Latest Release](https://github.com/YOUR_USERNAME/FantechWG9/releases/latest)
- [Report a Bug](https://github.com/YOUR_USERNAME/FantechWG9/issues/new/choose)
- [Fantech Official Site](https://www.fantechworld.com/)

---

<p align="center">Made with ❤️ for Mac gamers who love their WG9</p>