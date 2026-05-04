#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FONT_SRC="$ROOT_DIR/assets/fonts"
FONT_DEST="$HOME/.local/share/fonts"

mkdir -p "$FONT_DEST"

if compgen -G "$FONT_SRC/*" >/dev/null; then
  cp -n "$FONT_SRC"/* "$FONT_DEST"/
  fc-cache -fv
else
  echo "No local fonts found in assets/fonts. Add Meslo Nerd Font files there for Powerlevel10k icons."
fi
