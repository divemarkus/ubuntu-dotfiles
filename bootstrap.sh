#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() {
  printf '\n[+] %s\n' "$1"
}

require_ubuntu() {
  if [[ ! -f /etc/os-release ]]; then
    echo "Could not detect Linux distribution."
    exit 1
  fi

  # shellcheck disable=SC1091
  source /etc/os-release
  if [[ "${ID:-}" != "ubuntu" ]]; then
    echo "This bootstrap is intended for Ubuntu. Detected: ${PRETTY_NAME:-unknown}"
    exit 1
  fi
}

require_sudo() {
  if ! sudo -v; then
    echo "sudo access is required."
    exit 1
  fi
}

run_script() {
  local script="$1"
  bash "$ROOT_DIR/$script"
}

require_ubuntu
require_sudo

log "Updating system packages..."
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y

log "Installing base packages..."
run_script "packages/base.sh"

log "Installing developer tools..."
run_script "packages/dev.sh"

log "Installing desktop apps..."
run_script "packages/apps.sh"

log "Installing Zsh, Oh My Zsh, and Powerlevel10k..."
run_script "scripts/install-zsh.sh"

log "Applying dotfiles..."
run_script "scripts/apply-dotfiles.sh"

log "Applying GNOME configuration..."
run_script "scripts/apply-gnome.sh"

log "Refreshing font cache..."
run_script "scripts/install-fonts.sh"

log "Done. Reboot recommended."
