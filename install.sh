#!/usr/bin/env bash
# DXT's Dotfiles Installer
# Installs customizations over Vantesh dotfiles

set -e

echo "🖤 DXT's Niri Gothic Dotfiles Installer"
echo ""

# Check if Vantesh dotfiles are installed
if ! command -v walset &> /dev/null || ! command -v dms &> /dev/null; then
    echo "⚠️  Vantesh dotfiles not detected!"
    echo ""
    echo "Installing Vantesh dotfiles first..."
    echo ""
    
    if command -v curl &> /dev/null; then
        curl -fsSL https://raw.githubusercontent.com/Vantesh/dotfiles/main/install.sh | bash
    else
        echo "❌ curl not found. Please install curl first:"
        echo "   sudo pacman -S curl"
        exit 1
    fi
    
    echo ""
    echo "✅ Vantesh dotfiles installed!"
    echo "⚠️  Please logout/login and run this script again to apply customizations."
    exit 0
fi

echo "✅ Vantesh dotfiles detected!"
echo ""
echo "📦 Installing customizations..."
echo ""

# Backup existing configs
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
echo "💾 Creating backup at: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Copy configs
echo "📋 Applying configurations..."

# Niri
[[ -f ~/.config/niri/config.kdl ]] && cp ~/.config/niri/config.kdl "$BACKUP_DIR/"
cp -v config/niri/config.kdl ~/.config/niri/

# Ghostty
mkdir -p ~/.config/ghostty
cp -v config/ghostty/config ~/.config/ghostty/

# Fish
[[ -f ~/.config/fish/config.fish ]] && cp ~/.config/fish/config.fish "$BACKUP_DIR/"
cp -v config/fish/config.fish ~/.config/fish/

# Fastfetch
[[ -f ~/.config/fastfetch/config.jsonc ]] && cp ~/.config/fastfetch/config.jsonc "$BACKUP_DIR/"
cp -v config/fastfetch/config.jsonc ~/.config/fastfetch/
mkdir -p ~/.config/fastfetch/images
cp -v config/fastfetch/images/* ~/.config/fastfetch/images/ 2>/dev/null || true

# Vesktop
mkdir -p ~/.config/vesktop/themes
cp -v config/vesktop/themes/Gothic-Dark.css ~/.config/vesktop/themes/

# Update Vesktop settings to enable Gothic theme
if [[ -f ~/.config/vesktop/settings/settings.json ]]; then
    # Backup
    cp ~/.config/vesktop/settings/settings.json "$BACKUP_DIR/"
    
    # Enable Gothic-Dark theme (simple sed, may need manual adjustment)
    sed -i 's/"enabledThemes": \[\]/"enabledThemes": ["Gothic-Dark.css"]/' ~/.config/vesktop/settings/settings.json
fi

# DankMaterialShell
[[ -f ~/.config/DankMaterialShell/settings.json ]] && cp ~/.config/DankMaterialShell/settings.json "$BACKUP_DIR/"
cp -v config/DankMaterialShell/settings.json ~/.config/DankMaterialShell/

# Cursor
mkdir -p ~/.config/Cursor/User
[[ -f ~/.config/Cursor/User/settings.json ]] && cp ~/.config/Cursor/User/settings.json "$BACKUP_DIR/"
cp -v config/Cursor/settings.json ~/.config/Cursor/User/

# Environment
mkdir -p ~/.config/environment.d
cp -v config/environment.d/* ~/.config/environment.d/

# XDG configs
cp -v config/xdg-terminals.list ~/.config/
cp -v config/user-dirs.dirs ~/.config/
[[ -f config/google-chrome-flags.conf ]] && cp -v config/google-chrome-flags.conf ~/.config/

# Wallpapers
echo "🖼️ Installing wallpapers..."
mkdir -p ~/Pictures/Wallpapers
cp -v wallpapers/* ~/Pictures/Wallpapers/ 2>/dev/null || true

# Documentation
echo "📚 Installing documentation..."
cp -v docs/*.md ~/ 2>/dev/null || true

# Profile icon
if [[ -f assets/profile-icon.png ]]; then
    mkdir -p ~/.cache/wal
    cp -v assets/profile-icon.png ~/.cache/wal/icon.png
    
    # Apply to DMS if running
    if command -v dms &> /dev/null; then
        dms ipc call profile setImage ~/.cache/wal/icon.png 2>/dev/null || true
    fi
fi

echo ""
echo "✅ Installation complete!"
echo ""
echo "📝 Important:"
echo "  - Logout/login to apply Fish shell and locale changes"
echo "  - Reopen terminals to see Ghostty and random fastfetch"
echo "  - Restart Vesktop to see Gothic Dark theme"
echo "  - Press Super + F2 to see all keybinds"
echo ""
echo "📚 Documentation:"
echo "  - ~/ATALHOS-NIRI.md - Keybind reference"
echo "  - ~/GUIA-COMPLETO-NIRI.md - Full guide"
echo ""
echo "🎨 Enjoy your gothic Niri setup!"
echo ""

