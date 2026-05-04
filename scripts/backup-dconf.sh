#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$ROOT_DIR/gnome"
dconf dump / > "$ROOT_DIR/gnome/dconf-settings.conf"
echo "Wrote GNOME settings to gnome/dconf-settings.conf"
