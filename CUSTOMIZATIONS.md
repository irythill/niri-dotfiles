# 📝 Customizations Over Vantesh Dotfiles

This document lists all changes made to the base Vantesh dotfiles.

## 🎨 Visual Theme

**Aesthetic:** Gothic/Monochromatic
- Color scheme: Black, white, gray tones
- Accent: Dark blue-gray (#3d4758)
- Style: Minimal, elegant, clean

## 🔧 Configuration Changes

### Niri (`config/niri/config.kdl`)

**Changes:**
1. ✅ Caps Lock unlocked (commented out `ctrl:nocaps`)
2. ✅ Super+B opens Chrome instead of Brave
3. ✅ Added media controls for desktop keyboards:
   - Super+P: Play/Pause
   - Super+;: Next Track
   - Super+J: Previous Track
   - Super+M: Mute
   - Super+Shift+M: Volume Up
   - Super+Ctrl+M: Volume Down

### Ghostty (`config/ghostty/config`)

**NEW FILE** - Full Ghostty terminal configuration:
- Font: JetBrainsMono Nerd Font, size 9
- Background opacity: 0.95
- Shell integration: Fish
- Kitty graphics protocol enabled
- Custom keybindings
- Ligatures enabled

### Fish (`config/fish/config.fish`)

**Changes:**
1. ✅ Random fastfetch avatars on each terminal instance
2. ✅ Simplified implementation (direct Fish code, no wrapper script)

### Fastfetch (`config/fastfetch/config.jsonc`)

**Complete rewrite:**
- HyDE-inspired layout
- Compact display (no empty "break" lines)
- Nerd Font icons for all information
- Kitty graphics protocol for images
- Custom separators
- Gothic/minimal aesthetic

**Random avatars:**
- Images stored in `config/fastfetch/images/`
- New random image each terminal instance
- Fallback to ASCII logo if no images

### Vesktop (`config/vesktop/themes/Gothic-Dark.css`)

**NEW FILE** - Custom Discord theme:
- Monochromatic gothic color palette
- Ultra-dark backgrounds (#0a0a0a)
- Subtle blue-gray accents
- Desaturated role colors
- Minimal scrollbars
- Clean, elegant design
- Based on midnight-discord

### DankMaterialShell (`config/DankMaterialShell/settings.json`)

**Changes:**
1. ✅ Widget order: music → clock → weather (centered)
2. ✅ Removed focusedWindow from left
3. ✅ Removed systemUpdate, cpuUsage, battery from right
4. ✅ Increased dankBarSpacing: 2 → 8
5. ✅ Increased dankBarInnerPadding: 2 → 6

### Cursor (`config/Cursor/settings.json`)

**Changes:**
- Editor font: JetBrains Mono, size 14
- Terminal integrated font: JetBrainsMono Nerd Font, size 13
- Ligatures enabled

### Environment (`config/environment.d/`)

**10-defaults.conf:**
- Added BROWSER variable (Chrome)

**20-locale.conf (NEW):**
- LANG=en_US.UTF-8
- XDG_SESSION_TYPE=wayland
- XDG_CURRENT_DESKTOP=niri
- MOZ_ENABLE_WAYLAND=1

### XDG Configs

**xdg-terminals.list:**
- Ghostty as default terminal (com.mitchellh.ghostty.desktop)

**user-dirs.dirs (NEW):**
- Proper XDG directories configuration

**google-chrome-flags.conf (NEW):**
- --ozone-platform=x11 (for Chrome to work)

## 🖼️ Assets

### Wallpapers
- mask.png - Gothic mask warrior
- theCrow.png - Dark crow imagery
- (+ any other wallpapers you added)

### Fastfetch Images
- mask.png - Used for random fastfetch
- theCrow.png - Alternate avatar

### Profile Icon
- mask.png (256x256) - DMS profile picture

## 📊 Software Versions (Tested)

- Arch Linux (kernel 6.17.7-arch1-1)
- Niri (Wayland compositor)
- Ghostty 1.2.3
- Fish 4.1.2
- Fastfetch 2.54.0
- Matugen (from Vantesh)
- DankMaterialShell (Quickshell)
- Cursor 2.0.64

## 🎯 Key Features

1. **Gothic Aesthetic** - Monochromatic theme throughout
2. **Desktop Media Controls** - For keyboards without multimedia keys
3. **Random Fastfetch** - Different avatar each terminal
4. **Ghostty Integration** - Modern terminal with Fish
5. **Centered DMS Bar** - Balanced widget layout
6. **Gothic Discord** - Custom dark theme
7. **Complete Documentation** - Portuguese guides included

## 📝 Notes

- Shell: Fish (set as default with `chsh -s /usr/bin/fish`)
- Keyboard: Brazilian layout (br)
- Locale: English (en_US.UTF-8)
- Browser: Chrome (with X11 flags)
- GPU: NVIDIA GT 710 with nouveau driver

---

**Last Updated:** November 7, 2025

