#!/usr/bin/env bash
set -euo pipefail

if command -v code >/dev/null 2>&1; then
  echo "VS Code is already installed."
  exit 0
fi

sudo install -m 0755 -d /etc/apt/keyrings
wget -qO- https://packages.microsoft.com/keys/microsoft.asc |
  gpg --dearmor |
  sudo tee /etc/apt/keyrings/packages.microsoft.gpg >/dev/null
sudo chmod a+r /etc/apt/keyrings/packages.microsoft.gpg

echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" |
  sudo tee /etc/apt/sources.list.d/vscode.list >/dev/null

sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y code
