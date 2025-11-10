# 📚 Guia Completo - Niri + Dotfiles Vantesh

> **Sistema:** Arch Linux + Niri WM  
> **Dotfiles:** [Vantesh/dotfiles](https://github.com/Vantesh/dotfiles)  
> **Data:** 07/11/2025

---

## 📋 Índice

1. [Visão Geral do Sistema](#-visão-geral-do-sistema)
2. [Atalhos Principais](#-atalhos-principais)
3. [Personalização de Temas](#-personalização-de-temas)
4. [Terminal (Ghostty)](#-terminal-ghostty)
5. [Fastfetch](#-fastfetch)
6. [Navegadores](#-navegadores)
7. [Aplicativos Configurados](#-aplicativos-configurados)
8. [Solução de Problemas](#-solução-de-problemas)
9. [Dicas Avançadas](#-dicas-avançadas)

---

## 🌟 Visão Geral do Sistema

### Componentes Principais:

| Componente | Software | Arquivo de Config |
|------------|----------|-------------------|
| **WM** | Niri | `~/.config/niri/config.kdl` |
| **Terminal** | Ghostty | `~/.config/ghostty/config` |
| **Shell** | Fish | `~/.config/fish/config.fish` |
| **Launcher** | Rofi | `~/.config/rofi/config.rasi` |
| **Bar** | DankMaterialShell (quickshell) | `~/.config/DankMaterialShell/settings.json` |
| **Editor** | Cursor/Neovim | `~/.config/Cursor/User/settings.json` |
| **Temas** | Matugen | `~/.config/matugen/config.toml` |

### Sistema de Temas:

O sistema usa **Matugen** para gerar cores automaticamente baseadas no wallpaper:

```
Wallpaper → Matugen → Cores → Todos os apps
```

**Apps sincronizados automaticamente:**
- Rofi
- Spotify (Spicetify)
- Discord (Vesktop/Vencord)
- Terminal (Ghostty/Kitty)
- GTK 3/4
- Qt apps
- DankMaterialShell

---

## ⌨️ Atalhos Principais

> Para ver TODOS os atalhos: Pressione **`Super + F2`**

### Aplicativos Essenciais:

| Atalho | Aplicativo |
|--------|------------|
| `Super + Return` | Terminal (Ghostty) |
| `Super + Shift + Return` | Terminal Flutuante |
| `Super + Space` | Rofi (Menu de apps) |
| `Super + B` | Chrome |
| `Super + E` | Nautilus (Arquivos) |
| `Super + V` | Clipboard Manager |
| `Super + K` | Bitwarden (Senhas) |
| `Super + W` | **Wallpaper Picker** |

### Mídia e Volume (Desktop):

| Atalho | Função |
|--------|--------|
| `Super + P` | ▶️ Play/Pause |
| `Super + Semicolon (;)` | ⏭️ Próxima música |
| `Super + J` | ⏮️ Música anterior |
| `Super + M` | 🔇 Mute |
| `Super + Shift + M` | 🔊 Volume + |
| `Super + Ctrl + M` | 🔉 Volume - |

### Sistema:

| Atalho | Função |
|--------|--------|
| `Super + L` | Bloquear tela |
| `Super + Shift + S` | Dark/Light Mode |
| `Super + Shift + N` | Night Mode |
| `Super + F2` | Guia de atalhos |

**Documento completo:** `~/ATALHOS-NIRI.md`

---

## 🎨 Personalização de Temas

### Como Funciona:

1. **Wallpapers:** Coloque em `~/Pictures/Wallpapers/`
2. **Trocar:** Pressione `Super + W`
3. **Magia:** Matugen gera cores automaticamente!

### Trocar Wallpaper Manualmente:

```bash
# Método 1: Via comando (gera cores)
walset image ~/Pictures/Wallpapers/seu-wallpaper.jpg

# Método 2: Modo escuro/claro
walset image ~/Pictures/Wallpapers/wallpaper.jpg --mode dark
walset image ~/Pictures/Wallpapers/wallpaper.jpg --mode light

# Método 3: Esquema de cores diferente
walset image ~/wallpaper.jpg --scheme scheme-vibrant
```

### Esquemas de Cores Disponíveis:

- `scheme-tonal-spot` (padrão - equilibrado)
- `scheme-content` (baseado na imagem)
- `scheme-expressive` (cores intensas)
- `scheme-vibrant` (cores vibrantes)
- `scheme-monochrome` (preto e branco)
- `scheme-neutral` (neutro)

### Aplicar Apenas a um App:

```bash
# Spotify
~/.config/scripts/matugen/update_spotify.sh

# Discord
# Reabra o Vesktop

# Terminal
# Reabra o terminal
```

---

## 💻 Terminal (Ghostty)

### Configuração: `~/.config/ghostty/config`

### Personalizar Fonte:

```conf
# Mudar tamanho
font-size = 11  # Atual

# Mudar família
font-family = JetBrainsMono Nerd Font
# Outras: FiraCode Nerd Font, Hack Nerd Font, etc
```

### Personalizar Transparência:

```conf
# Atual: 95% opaco
background-opacity = 0.95

# Mais transparente
background-opacity = 0.85

# Totalmente opaco
background-opacity = 1.0
```

### Personalizar Padding:

```conf
window-padding-x = 8  # Horizontal
window-padding-y = 8  # Vertical

# Exemplo: sem padding
window-padding-x = 0
window-padding-y = 0
```

### Mudar Cursor:

```conf
cursor-style = block  # Atual
# Opções: block, beam, underline

cursor-style-blink = true  # Pisca
# false = não pisca
```

### Atalhos Customizados:

No próprio `config`, seção keybinds:

```conf
# Aumentar/diminuir fonte
keybind = ctrl+shift+equal=increase_font_size:1
keybind = ctrl+shift+minus=decrease_font_size:1
keybind = ctrl+shift+0=reset_font_size

# Copiar/Colar
keybind = ctrl+shift+c=copy_to_clipboard
keybind = ctrl+shift+v=paste_from_clipboard
```

---

## 🎭 Fastfetch

### Configuração: `~/.config/fastfetch/config.jsonc`

### Mudar Imagem:

```jsonc
"logo": {
    "type": "kitty",
    "source": "/caminho/para/sua/imagem.png",
    "width": 22,
    "height": 11
}
```

### Mudar Tamanho da Imagem:

```jsonc
"width": 22,  // Largura
"height": 11  // Altura

// Mais quadrado: mesma proporção
// Exemplo: 20x20, 15x15
```

### Usar Logo ASCII ao Invés de Imagem:

```jsonc
"logo": {
    "type": "small"  // ou "auto", "arch", "niri"
}
```

### Adicionar/Remover Informações:

No array `"modules"`, adicione ou remova:

```jsonc
// Adicionar Uptime
{
    "type": "uptime",
    "key": "  Uptime"
}

// Adicionar CPU Temperature
{
    "type": "cpu",
    "key": "  CPU",
    "temp": true
}

// Adicionar GPU Driver
{
    "type": "gpu",
    "key": "  GPU",
    "driver": true
}
```

### Mudar Ícones:

```jsonc
// Atual: ícones Nerd Font
"key": "  OS"      //  = ícone Linux
"key": "  CPU"     //  = ícone CPU
"key": "  Memory"  //  = ícone RAM

// Sem ícones:
"key": "OS"
"key": "CPU"

// Ícones diferentes (consulte Nerd Fonts)
"key": " OS"   // Outro ícone
```

### Desabilitar Fastfetch ao Abrir Terminal:

Edite `~/.config/fish/config.fish` e comente:

```fish
# if status is-interactive; and type -q fastfetch
#     fastfetch
# end
```

---

## 🌐 Navegadores

### Chrome

**Arquivo de flags:** `~/.config/google-chrome-flags.conf`

```conf
# Atual (funciona com X11)
--ozone-platform=x11

# Se quiser testar Wayland nativo:
# --ozone-platform=wayland
# --enable-features=UseOzonePlatform
```

### Brave

**Arquivo de flags:** `~/.config/brave-flags.conf`

```conf
--enable-features=UseOzonePlatform
--ozone-platform=wayland
--password-store=gnome-libsecret
```

---

## 📦 Aplicativos Configurados

### Spotify (Spicetify)

**Configuração:** `~/.config/spicetify/config-xpui.ini`

**Tema atual:** Marketplace com cores do Matugen

**Aplicar mudanças:**
```bash
spicetify backup apply
```

**Mudar tema:**
```bash
# Listar temas
spicetify config current_theme

# Aplicar tema
spicetify config current_theme NOME_DO_TEMA
spicetify apply
```

### Discord (Vesktop/Vencord)

**Configuração:** `~/.config/vesktop/settings/settings.json`

**Tema atual:** Matugen.css (gerado automaticamente)

**Arquivo do tema:** `~/.config/vesktop/themes/Matugen.css`

**Ativar/desativar:**
```json
"enabledThemes": ["Matugen.css"]  // Ativado
"enabledThemes": []                // Desativado
```

### Kitty (Terminal alternativo)

**Configuração:** `~/.config/kitty/kitty.conf`

**Fonte atual:** JetBrainsMono Nerd Font, tamanho 15

**Cores:** `~/.config/kitty/colors.conf` (gerado pelo Matugen)

---

## 🎨 Ícones e Perfil

### Ícone de Usuário (DMS):

**Localização:** `~/.cache/wal/icon.png`

**Atual:** mask.png (256x256)

**Trocar ícone:**

```bash
# Método 1: Copiar imagem
cp sua-imagem.png ~/.cache/wal/icon.png

# Método 2: Aplicar via DMS
dms ipc call profile setImage ~/.cache/wal/icon.png

# Método 3: Trocar wallpaper (atualiza automaticamente)
# Super + W → Selecione wallpaper
```

**Requisitos:**
- Formato: PNG
- Tamanho recomendado: 256x256 ou 512x512
- Maior que isso pode dar erro no DMS

### Redimensionar Imagem:

```bash
# Redimensionar para 256x256
magick sua-imagem.png -resize 256x256 ~/.cache/wal/icon.png

# Aplicar no DMS
dms ipc call profile setImage ~/.cache/wal/icon.png
```

---

## 🔧 Configurações do Sistema

### Idioma e Teclado

**Idioma:** `~/.config/environment.d/20-locale.conf`

```bash
# Atual: Inglês
LANG=en_US.UTF-8

# Português:
# LANG=pt_BR.UTF-8
```

**Teclado:** `~/.config/niri/config.kdl` (linha 5)

```kdl
keyboard {
    xkb {
        layout "br"  // Teclado brasileiro
        // layout "us"  // Teclado americano
    }
}
```

### Caps Lock

**Atual:** Funcionamento normal (caps lock normal)

**Se quiser mapear como Escape:**

```kdl
keyboard {
    xkb {
        layout "br"
        options "ctrl:nocaps"  // Caps Lock vira Escape
    }
}
```

### Terminal Padrão

**Arquivo:** `~/.config/xdg-terminals.list`

```
# Ordem de preferência (primeiro = padrão)
com.mitchellh.ghostty.desktop  # Atual
kitty.desktop                   # Fallback
```

**Trocar:**
- Mova o terminal desejado para o topo
- Próximo `Super + Return` usará ele

### Navegador Padrão

**Configuração:** `~/.config/environment.d/10-defaults.conf`

```bash
BROWSER=/usr/bin/google-chrome-stable  # Atual

# Trocar para Brave:
# BROWSER=/usr/bin/brave

# Aplicar via xdg-settings:
# xdg-settings set default-web-browser brave-browser.desktop
```

---

## 🎨 Matugen - Sistema de Temas

### O que é?

Matugen gera paletas de cores Material Design baseadas em imagens ou cores sólidas.

### Como Usar:

```bash
# Aplicar wallpaper (modo dark)
walset image ~/Pictures/Wallpapers/wallpaper.jpg

# Aplicar wallpaper (modo light)
walset image ~/Pictures/Wallpapers/wallpaper.jpg --mode light

# Usar cor sólida
walset color "#ff5733"

# Esquema diferente
walset image ~/wallpaper.jpg --scheme scheme-vibrant
```

### Onde as Cores São Aplicadas:

**Automaticamente gerados:**
- `~/.config/rofi/colors.rasi` - Rofi
- `~/.config/spicetify/Themes/marketplace/color.ini` - Spotify
- `~/.config/vesktop/themes/Matugen.css` - Discord
- `~/.config/kitty/colors.conf` - Kitty
- `~/.config/gtk-3.0/gtk.css` - Apps GTK3
- `~/.config/gtk-4.0/gtk.css` - Apps GTK4
- `~/.cache/DankMaterialShell/dms-colors.json` - Barra

### Personalizar Templates:

**Arquivo:** `~/.config/matugen/config.toml`

Aqui você pode adicionar templates customizados para outros apps!

---

## 🖥️ Terminal (Ghostty)

### Configuração Completa: `~/.config/ghostty/config`

### Fonte:

```conf
# Família
font-family = JetBrainsMono Nerd Font

# Tamanho
font-size = 9  # Atual (compacto para fastfetch)

# Variantes
font-style = Regular
font-style-bold = Bold
font-style-italic = Italic
```

**Outras fontes Nerd Font:**
- FiraCode Nerd Font
- Hack Nerd Font
- SourceCodePro Nerd Font
- CascadiaCode Nerd Font

### Visual:

```conf
# Transparência
background-opacity = 0.95  # 95% opaco
# 1.0 = totalmente opaco
# 0.8 = bem transparente

# Padding (espaço interno)
window-padding-x = 8
window-padding-y = 8

# Decorações de janela
window-decoration = true
window-theme = auto  # segue sistema (dark/light)
```

### Cursor:

```conf
cursor-style = block        # Bloco (atual)
# beam = barra vertical
# underline = sublinhado

cursor-style-blink = true   # Pisca
```

### Shell Integration:

```conf
shell-integration = fish
shell-integration-features = cursor,sudo,title

# Features disponíveis:
# - cursor: Forma do cursor muda
# - sudo: Destaque em comandos sudo
# - title: Título da janela dinâmico
```

### Copiar ao Selecionar:

```conf
copy-on-select = clipboard  # Copia ao selecionar
# none = não copia
# primary = área de transferência primária
```

### Keybindings Úteis:

```conf
# Copiar/Colar
keybind = ctrl+shift+c=copy_to_clipboard
keybind = ctrl+shift+v=paste_from_clipboard

# Zoom da fonte
keybind = ctrl+shift+equal=increase_font_size:1
keybind = ctrl+shift+minus=decrease_font_size:1
keybind = ctrl+shift+0=reset_font_size

# Tabs (se usar)
keybind = ctrl+shift+t=new_tab
keybind = ctrl+shift+w=close_surface
keybind = ctrl+tab=next_tab
keybind = ctrl+shift+tab=previous_tab

# Nova janela
keybind = ctrl+shift+n=new_window
```

---

## 🎭 Fastfetch

### Configuração: `~/.config/fastfetch/config.jsonc`

### Estrutura:

```jsonc
{
    "logo": { },        // Imagem/logo
    "display": { },     // Formatação
    "modules": [ ]      // Informações exibidas
}
```

### Personalizar Imagem:

```jsonc
"logo": {
    "type": "kitty",                    // Tipo (kitty, sixel, auto)
    "source": "/caminho/imagem.png",    // Sua imagem
    "width": 22,                        // Largura
    "height": 11,                       // Altura
    "padding": {
        "top": 1,
        "right": 4
    }
}
```

**Dica:** Proporção ~2:1 (width:height) fica mais quadrada!

### Usar Logo ASCII:

```jsonc
"logo": {
    "type": "small"  // Logo pequeno
}

// Outras opções:
// "auto" - Logo grande da distro
// "arch" - Logo do Arch específico
// "none" - Sem logo
```

### Adicionar Informações:

```jsonc
"modules": [
    // Informações disponíveis:
    { "type": "title" },      // user@host
    { "type": "os" },         // Sistema operacional
    { "type": "kernel" },     // Kernel
    { "type": "packages" },   // Pacotes instalados
    { "type": "shell" },      // Shell
    { "type": "terminal" },   // Terminal
    { "type": "wm" },         // Window Manager
    { "type": "display" },    // Resolução
    { "type": "cpu" },        // Processador
    { "type": "gpu" },        // Placa de vídeo
    { "type": "memory" },     // RAM
    { "type": "disk" },       // Disco
    { "type": "uptime" },     // Tempo ligado
    { "type": "battery" },    // Bateria (laptop)
    
    // Separadores:
    "break",                  // Linha vazia
    { "type": "custom", "format": "────────" }  // Linha
]
```

### Personalizar Keys (Labels):

```jsonc
{
    "type": "os",
    "key": "  OS"  // Com ícone
}

{
    "type": "os",
    "key": "OS"    // Sem ícone
}

{
    "type": "os",
    "key": " Distro"  // Ícone e texto customizado
}
```

### Separador Customizado:

```jsonc
"display": {
    "separator": " : ",  // Atual
    // Opções: " | ", " → ", " = ", etc
    "key": {
        "width": 12  // Largura da coluna de labels
    }
}
```

### Desabilitar Auto-start:

Edite `~/.config/fish/config.fish`:

```fish
# Comente estas linhas:
# if status is-interactive; and type -q fastfetch
#     fastfetch
# end
```

---

## 🎨 DankMaterialShell (Barra Superior)

### Configuração: `~/.config/DankMaterialShell/settings.json`

### Transparência:

```json
"dankBarTransparency": 0.9,         // Barra
"dankBarWidgetTransparency": 0.9,   // Widgets
"popupTransparency": 0.9,           // Popups
```

**Valores:** 0.0 (invisível) a 1.0 (opaco)

### Widgets Visíveis:

```json
"dankBarLeftWidgets": [
    "launcherButton",
    "workspaceSwitcher",
    "focusedWindow"
],
"dankBarCenterWidgets": [
    "music",
    "clock",
    "weather"
],
"dankBarRightWidgets": [
    "systemUpdate",
    "systemTray",
    "cpuUsage",
    "battery",
    "controlCenterButton",
    "notificationButton"
]
```

### Controles Disponíveis:

```bash
# Dark/Light mode
dms ipc call theme toggle

# Night mode
dms ipc call nightmode toggle

# Wallpaper
dms ipc call wallpaper set /caminho/wallpaper.jpg

# Ícone de perfil
dms ipc call profile setImage /caminho/icon.png

# Verificar se está rodando
pgrep -a dms
```

---

## 🐟 Fish Shell

### Configuração: `~/.config/fish/config.fish`

### Funcionalidades do Fish:

- ✅ **Autosugestões:** Digite e veja sugestões em cinza
- ✅ **Aceitar sugestão:** Pressione `→` (seta direita)
- ✅ **Histórico:** `↑` e `↓` para navegar
- ✅ **Syntax highlighting:** Comandos válidos ficam coloridos
- ✅ **Autocomplete:** Tab para completar

### Aliases e Abreviações:

**Arquivo:** `~/.config/fish/conf.d/abbr.fish.tmpl`

Exemplo de abreviações úteis:

```fish
# Git
abbr -a g git
abbr -a gs git status
abbr -a ga git add
abbr -a gc git commit

# Sistema
abbr -a update sudo pacman -Syu
abbr -a install sudo pacman -S

# Navegação
abbr -a .. cd ..
abbr -a ... cd ../..
```

### Funções Personalizadas:

Diretório: `~/.config/fish/functions/`

Já existem várias funções úteis:
- `la` - ls detalhado
- `ll` - ls long format
- `cat` - usa bat (colorido)
- `extract` - extrai qualquer arquivo compactado

---

## 🎯 Cursor IDE

### Configuração: `~/.config/Cursor/User/settings.json`

```json
{
    // Fonte do editor
    "editor.fontFamily": "'JetBrains Mono', monospace",
    "editor.fontSize": 14,
    "editor.fontLigatures": true,
    
    // Terminal integrado
    "terminal.integrated.fontFamily": "'JetBrainsMono Nerd Font'",
    "terminal.integrated.fontSize": 13
}
```

**Personalizar:**
- Mude `fontSize` para ajustar tamanho
- Mude `fontFamily` para outra fonte
- `fontLigatures` = true/false (setas, >=, etc)

---

## 🛠️ Solução de Problemas

### Chrome não carrega páginas:

```bash
# Fechar todos os Chromes
killall chrome

# Testar com X11
google-chrome-stable --ozone-platform=x11

# Se funcionar, já está configurado em:
# ~/.config/google-chrome-flags.conf
```

### Rofi não abre:

```bash
# Verificar se cores foram geradas
ls -la ~/.config/rofi/colors.rasi

# Regerar temas
walset image ~/Pictures/Wallpapers/qualquer-wallpaper.jpg
```

### DMS não está rodando:

```bash
# Verificar
pgrep -a dms

# Iniciar manualmente
dms run -d

# Deve iniciar automaticamente no boot (config.kdl linha 327)
```

### Terminal não muda para Ghostty:

```bash
# Verificar ordem de preferência
cat ~/.config/xdg-terminals.list

# Ghostty deve estar no topo!
```

### Fish não é a shell padrão:

```bash
# Verificar atual
echo $SHELL

# Trocar para Fish
chsh -s /usr/bin/fish

# Relogar para aplicar
```

---

## 💡 Dicas Avançadas

### Atalhos Customizados no Niri:

Edite `~/.config/niri/config.kdl` na seção `binds`:

```kdl
// Exemplo: Abrir Firefox
Mod+Shift+B hotkey-overlay-title="Open Firefox" { spawn "firefox"; }

// Exemplo: Screenshot da área
Mod+S hotkey-overlay-title="Screenshot Area" { 
    spawn "hyprshot" "-m" "region" "--clipboard-only"; 
}

// Exemplo: Abrir htop
Mod+H hotkey-overlay-title="Task Manager" { 
    spawn-sh "xdg-terminal-exec htop"; 
}
```

**Sempre valide após editar:**
```bash
niri validate
```

### Criar Workspace Automático para App:

```kdl
window-rule {
    match app-id="spotify"
    open-on-workspace 9  // Sempre abre no workspace 9
}

window-rule {
    match app-id="discord"
    open-on-workspace 8
}
```

### Wallpaper Diferente por Monitor:

(Requer configuração avançada no matugen/walset)

### Backup de Configurações:

```bash
# Dotfiles são gerenciados pelo chezmoi
chezmoi update  # Atualizar dotfiles

# Backup manual
cp -r ~/.config ~/backup-config-$(date +%Y%m%d)
```

---

## 📁 Estrutura de Arquivos Importantes

```
~/.config/
├── niri/
│   └── config.kdl              # Config principal do Niri
├── ghostty/
│   └── config                  # Config do Ghostty
├── fish/
│   ├── config.fish             # Config principal Fish
│   └── functions/              # Funções customizadas
├── fastfetch/
│   └── config.jsonc            # Fastfetch (imagem mask)
├── rofi/
│   └── colors.rasi             # Cores (gerado por matugen)
├── matugen/
│   └── config.toml             # Gerador de temas
├── DankMaterialShell/
│   └── settings.json           # Barra superior
├── spicetify/
│   └── config-xpui.ini         # Spotify
├── vesktop/
│   ├── settings/settings.json  # Discord/Vencord
│   └── themes/Matugen.css      # Tema Discord
├── Cursor/User/
│   └── settings.json           # Cursor IDE
├── environment.d/
│   ├── 10-defaults.conf        # Apps padrão
│   └── 20-locale.conf          # Idioma e Wayland
└── Pictures/Wallpapers/        # Seus wallpapers

~/.cache/
└── wal/
    ├── icon.png                # Ícone de perfil
    └── colors.json             # Cores atuais
```

---

## 🎯 Workflows Comuns

### Trocar Tema Completo:

```bash
# 1. Adicione wallpaper novo
cp wallpaper.jpg ~/Pictures/Wallpapers/

# 2. Aplique via picker
# Super + W → Selecione

# 3. Tudo atualiza automaticamente!
# - Rofi
# - Spotify
# - Discord
# - Terminal
# - Barra
# - GTK apps
```

### Configurar App Novo:

```bash
# 1. Instale o app
sudo pacman -S nome-do-app

# 2. Crie atalho no Niri
# Edite ~/.config/niri/config.kdl

# 3. Adicione na seção binds:
Mod+TECLA hotkey-overlay-title="Descrição" { spawn "comando"; }

# 4. Valide
niri validate
```

### Personalizar Rofi:

**Arquivo:** `~/.config/rofi/config.rasi`

```css
/* Mudar tamanho da janela */
window {
    width: 36%;   // Largura
    height: 46%;  // Altura
}

/* Mudar border radius */
window {
    border-radius: 25px;  // Atual
    // 0px = quadrado
    // 50px = bem arredondado
}

/* Mudar opacidade */
window {
    background-color: @background;
    /* @background já vem do matugen */
}
```

---

## 🐛 Debug

### Ver Logs do Niri:

```bash
# Logs da sessão atual
journalctl --user -u niri -f

# Logs do boot
journalctl -b -u niri
```

### Testar Comando de Atalho:

```bash
# Ao invés de adicionar no config, teste primeiro:
dms ipc call mpris playPause
dms ipc call audio increment 5
dms ipc call theme toggle
```

### Recarregar Configs:

```bash
# Niri: recarrega automaticamente ao salvar!

# DMS: reiniciar
killall quickshell
dms run -d

# Rofi: testa
rofi -show drun
```

---

## 📚 Recursos

### Documentação:

- **Niri:** https://github.com/YaLTeR/niri
- **Ghostty:** https://ghostty.org/docs
- **Matugen:** https://github.com/InioX/matugen
- **Fish:** https://fishshell.com/docs/current/
- **Fastfetch:** https://github.com/fastfetch-cli/fastfetch

### Seus Arquivos de Referência:

- `~/ATALHOS-NIRI.md` - Todos os atalhos
- `~/.config/niri/config.kdl` - Config comentado

---

## 🎨 Exemplo de Personalização Completa

### Cenário: Quero tema cyberpunk roxo/azul

```bash
# 1. Encontre wallpaper cyberpunk
# Adicione em ~/Pictures/Wallpapers/cyberpunk.jpg

# 2. Aplique com esquema vibrant
walset image ~/Pictures/Wallpapers/cyberpunk.jpg --scheme scheme-vibrant

# 3. Ajuste fastfetch se quiser
# Edite ~/.config/fastfetch/config.jsonc
# Mude "source" para imagem relacionada

# 4. Pronto! Todo sistema atualizado:
# - Rofi: cores roxas/azuis
# - Spotify: tema cyberpunk
# - Discord: tema cyberpunk  
# - Terminal: cores sincronizadas
# - Barra: cores sincronizadas
```

---

## ⚡ Quick Reference

### Comandos Essenciais:

```bash
# Aplicar wallpaper
walset image ~/Pictures/Wallpapers/wallpaper.jpg

# Validar config do Niri
niri validate

# Controlar DMS
dms ipc call theme toggle      # Dark/Light
dms ipc call mpris playPause   # Mídia
dms ipc call audio mute        # Mute

# Ver atalhos
# Super + F2 (dentro do Niri)

# Fastfetch
fastfetch                      # Exibir
fastfetch --logo none          # Sem logo
```

---

## 🎯 Checklist de Configuração Inicial

- [x] Wallpapers em `~/Pictures/Wallpapers/`
- [x] Aplicar wallpaper inicial (`Super + W`)
- [x] Shell configurada (Fish)
- [x] Terminal configurado (Ghostty)
- [x] Fonte ajustada (tamanho 9)
- [x] Fastfetch com imagem personalizada
- [x] Ícone de perfil (mask.png)
- [x] Chrome funcionando
- [x] Atalhos de mídia configurados
- [x] Documentação lida (`Super + F2`)

---

**Criado em:** 07/11/2025  
**Para:** dxt  
**Sistema:** Arch Linux + Niri WM  
**Dotfiles:** Vantesh

---

**Aproveite seu sistema perfeito!** 🚀✨

Para dúvidas, consulte:
- `~/ATALHOS-NIRI.md` - Lista completa de atalhos
- Este arquivo - Guia de personalização
- `Super + F2` - Atalhos no sistema

