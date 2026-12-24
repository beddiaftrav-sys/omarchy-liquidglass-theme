# LiquidGlass — Omarchy theme

Dark "liquid glass" theme for [Omarchy](https://omarchy.org), ported from a KDE Plasma setup
(LiquidGlass Plasma style) with an indigo dusk palette and a blue `#3f7ff0` accent.
Works on Omarchy 4 and Omarchy 3.

## Install

```
omarchy-theme-install https://github.com/beddiaftrav-sys/omarchy-liquidglass-theme
```

Optional, once, for the matching mouse cursor (and on Omarchy 3 also the icon set).
It installs into your home directory, no sudo:

```
~/.config/omarchy/themes/liquidglass/install-extras.sh
```

## What you get

| | Omarchy 4 | Omarchy 3 |
|---|---|---|
| Colors for the shell, terminals, btop, editors, browser | yes | yes |
| Wallpaper | yes | yes |
| Blue window border | yes | yes |
| 14px rounded corners and blur | no, use Omarchy's own Glassy and corner settings | yes |
| WhiteSur cursor (`install-extras.sh`) | yes | yes |
| Paperbox icon set (`install-extras.sh`) | no, Omarchy 4 always uses its own icons | yes |

Omarchy 4 does not accept Lua or terminal configs from a theme installed from git, so this
theme ships none in its root and installs without any "Ignored" notice.

## Contents

- `colors.toml` — palette, with both the Omarchy 4 names and the Omarchy 3 `colorN` names
- `backgrounds/` — the desktop wallpaper (Unsplash, Sebastian Svenson)
- `preview.png` — screenshot of the theme on a real Omarchy 4.6.3 desktop (that machine also has its own glass settings for the bar and windows, which the theme does not install)
- `hyprland.conf`, `waybar.css`, `icons.theme` (MacTahoe-dark, used only where that icon set is installed) — used by Omarchy 3 only
- `keyboard.rgb` — keyboard backlight color
- `extras/cursors.tar.zst` — WhiteSur cursors by vinceliuice (GPL-3.0)
- `extras/icons.tar.zst` — Besgnulinux Paperbox Extra Colourful Glass icon themes (GPL-3.0, license inside)
- `extras/neovim.lua` — Tokyo Night colorscheme, copied into place on Omarchy 3

Not ported (KDE-only or not redistributable): Plasma style, Kvantum, Aurorae window decoration,
SF Pro fonts, SDDM and lock screen themes.
