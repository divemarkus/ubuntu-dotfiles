#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ "${XDG_CURRENT_DESKTOP:-}" != *"GNOME"* ]] && ! command -v gsettings >/dev/null 2>&1; then
  echo "GNOME does not appear to be available; skipping GNOME configuration."
  exit 0
fi

if [[ -f "$ROOT_DIR/gnome/dconf-settings.conf" ]]; then
  dconf load / < "$ROOT_DIR/gnome/dconf-settings.conf" || true
fi

if command -v gnome-extensions >/dev/null 2>&1 && [[ -f "$ROOT_DIR/gnome/extensions.txt" ]]; then
  while IFS= read -r ext; do
    [[ -z "$ext" || "$ext" =~ ^# ]] && continue
    if gnome-extensions list | grep -qx "$ext"; then
      gnome-extensions enable "$ext" || true
    else
      echo "GNOME extension is not installed: $ext"
    fi
  done < "$ROOT_DIR/gnome/extensions.txt"
fi
