#!/bin/bash
# Kanata WG9 - Quick Install Script for macOS
# Usage: curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/FantechWG9/main/install.sh | bash

set -e

APP_NAME="Kanata WG9.app"
REPO="YOUR_USERNAME/FantechWG9"
INSTALL_DIR="/Applications"

echo "🔧 Kanata WG9 - Fantech WG9 Configuration for macOS"
echo "=================================================="
echo ""

# Check macOS version
MACOS_VERSION=$(sw_vers -productVersion)
MAJOR_VERSION=$(echo "$MACOS_VERSION" | cut -d. -f1)
if [ "$MAJOR_VERSION" -lt 14 ]; then
    echo "❌ Requires macOS 14.0 (Sonoma) or later. You have $MACOS_VERSION"
    exit 1
fi
echo "✅ macOS $MACOS_VERSION detected"

# Check if app already exists
if [ -d "$INSTALL_DIR/$APP_NAME" ]; then
    echo "⚠️  $APP_NAME already exists in $INSTALL_DIR"
    read -p "   Overwrite? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    echo "🗑️  Removing old version..."
    rm -rf "$INSTALL_DIR/$APP_NAME"
fi

# Download latest release
echo "📥 Downloading latest release..."
DOWNLOAD_URL="https://github.com/$REPO/releases/latest/download/$APP_NAME.zip"
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"

if ! curl -fsSL -o "$APP_NAME.zip" "$DOWNLOAD_URL"; then
    echo "❌ Failed to download. Check if releases exist at: https://github.com/$REPO/releases"
    echo "   You can also download manually from the releases page."
    exit 1
fi

echo "📦 Extracting..."
unzip -q "$APP_NAME.zip"

# Remove quarantine attribute (prevents "damaged app" error)
echo "🔓 Removing quarantine attribute..."
xattr -cr "$APP_NAME"

# Move to Applications
echo "📂 Installing to $INSTALL_DIR..."
mv "$APP_NAME" "$INSTALL_DIR/"

# Cleanup
cd /
rm -rf "$TEMP_DIR"

echo ""
echo "✅ Installation complete!"
echo ""
echo "🚀 To launch:"
echo "   open -a \"$APP_NAME\""
echo ""
echo "🔐 First launch: Right-click the app in Applications → Open"
echo "   (Required because the app is not notarized)"
echo ""
echo "🛡️  Grant Input Monitoring permission when prompted:"
echo "   System Settings → Privacy & Security → Input Monitoring"
echo ""
echo "🎮 Enjoy your configured WG9!"