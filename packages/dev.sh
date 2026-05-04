#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

bash "$ROOT_DIR/scripts/install-docker.sh"
bash "$ROOT_DIR/scripts/install-vscode.sh"

sudo DEBIAN_FRONTEND=noninteractive apt install -y \
  docker-compose-plugin \
  python3 \
  python3-pip \
  python3-venv \
  nodejs \
  npm
