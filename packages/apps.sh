#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

bash "$ROOT_DIR/scripts/install-chrome.sh"
bash "$ROOT_DIR/scripts/install-keepassxc.sh"

sudo DEBIAN_FRONTEND=noninteractive apt install -y \
  flatpak \
  vlc

if ! flatpak remote-list | grep -q '^flathub'; then
  sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
fi

flatpak install -y flathub org.signal.Signal || true
