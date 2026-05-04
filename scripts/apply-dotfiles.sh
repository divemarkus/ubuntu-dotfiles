#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOTFILES_DIR="$ROOT_DIR/dotfiles"

if ! command -v stow >/dev/null 2>&1; then
  sudo DEBIAN_FRONTEND=noninteractive apt install -y stow
fi

cd "$DOTFILES_DIR"

for package in */; do
  package="${package%/}"
  echo "Stowing $package..."
  stow --target="$HOME" --restow "$package"
done
