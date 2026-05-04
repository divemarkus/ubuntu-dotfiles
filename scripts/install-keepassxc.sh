#!/usr/bin/env bash
set -euo pipefail

if command -v keepassxc >/dev/null 2>&1; then
  echo "KeePassXC is already installed."
  exit 0
fi

sudo DEBIAN_FRONTEND=noninteractive apt install -y keepassxc
