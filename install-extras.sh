#!/bin/bash
# Adds the parts of the LiquidGlass look that a theme alone cannot carry.
# Everything goes into your home directory; no sudo.
#
#   Omarchy 4: installs the WhiteSur cursors and selects them.
#   Omarchy 3: installs the WhiteSur cursors and the Paperbox icon set,
#              adds the Neovim colorscheme, and re-applies the theme.
#
#   ~/.config/omarchy/themes/liquidglass/install-extras.sh
set -euo pipefail

THEME_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_NAME="$(basename "$THEME_DIR")"
ICONS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
ICON_THEME="bes-paperbox-extra-colourful-glass-dark"
CURSOR_THEME="WhiteSur-cursors"
CURSOR_SIZE=24
MARK="# liquidglass-cursor"

for cmd in tar zstd; do
  command -v "$cmd" >/dev/null || { echo "Missing '$cmd'. Install it with: sudo pacman -S $cmd" >&2; exit 1; }
done
for f in icons.tar.zst cursors.tar.zst neovim.lua; do
  [[ -f "$THEME_DIR/extras/$f" ]] || { echo "Missing $THEME_DIR/extras/$f" >&2; exit 1; }
done

mkdir -p "$ICONS_DIR"
echo "Installing cursors into $ICONS_DIR ..."
tar --zstd -xf "$THEME_DIR/extras/cursors.tar.zst" -C "$ICONS_DIR"

# Omarchy 4 is told apart by its version, or by its shell when the version
# cannot be read. (Not every Omarchy 4 release has omarchy-cursors.)
is_omarchy_4() {
  local major=""
  if command -v omarchy-version >/dev/null; then
    major=$(omarchy-version 2>/dev/null | grep -oE '[0-9]+' | head -n 1 || true)
  fi
  if [[ -n $major ]]; then
    (( major >= 4 ))
  else
    command -v omarchy-shell >/dev/null
  fi
}

if is_omarchy_4; then
  # Omarchy 4 uses its own icons and takes no Lua from a theme, so the cursor
  # is the only extra that applies.
  if command -v omarchy-cursors >/dev/null; then
    omarchy-cursors set "$CURSOR_THEME"
  else
    # No cursor command: select it for GTK apps and Hyprland now, and keep it
    # across logins through the user's own Hyprland config.
    HYPR_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprland.lua"
    if command -v gsettings >/dev/null; then
      gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME" 2>/dev/null || true
    fi
    if [[ -f $HYPR_CONFIG ]] && ! grep -q 'XCURSOR_THEME' "$HYPR_CONFIG"; then
      printf '\n-- liquidglass-cursor\nhl.env("XCURSOR_THEME", "%s")\n' "$CURSOR_THEME" >>"$HYPR_CONFIG"
    fi
    if command -v hyprctl >/dev/null; then
      hyprctl setcursor "$CURSOR_THEME" "$CURSOR_SIZE" >/dev/null 2>&1 || true
    fi
  fi
  echo "Done. Cursor set to $CURSOR_THEME."
  exit 0
fi

# Omarchy 3
echo "Installing icons into $ICONS_DIR ..."
tar --zstd -xf "$THEME_DIR/extras/icons.tar.zst" -C "$ICONS_DIR"
if command -v gtk-update-icon-cache >/dev/null; then
  gtk-update-icon-cache -q -f "$ICONS_DIR/bes-paperbox-extra-colourful-glass" || true
  gtk-update-icon-cache -q -f "$ICONS_DIR/$ICON_THEME" || true
fi
echo "$ICON_THEME" >"$THEME_DIR/icons.theme"
cp "$THEME_DIR/extras/neovim.lua" "$THEME_DIR/neovim.lua"

# Make Hyprland use the cursor theme (once; safe to run this script again).
if ! grep -qF "$MARK" "$THEME_DIR/hyprland.conf"; then
  cat >>"$THEME_DIR/hyprland.conf" <<EOF

$MARK
env = XCURSOR_THEME,$CURSOR_THEME
exec = hyprctl setcursor $CURSOR_THEME $CURSOR_SIZE
EOF
fi
if command -v gsettings >/dev/null; then
  gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME" 2>/dev/null || true
fi

if command -v omarchy-theme-set >/dev/null; then
  OMARCHY_THEME_SKIP_BACKGROUND=1 omarchy-theme-set "$THEME_NAME"
  echo "Done. Theme '$THEME_NAME' re-applied with icons and cursor."
else
  echo "Done. omarchy-theme-set was not found, so apply the theme yourself."
fi
