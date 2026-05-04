#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y \
  apt-transport-https \
  ca-certificates \
  curl \
  wget \
  git \
  gnupg \
  lsb-release \
  unzip \
  zip \
  build-essential \
  software-properties-common \
  zsh \
  stow \
  tmux \
  neovim \
  htop \
  btop \
  tree \
  ripgrep \
  fd-find \
  jq \
  fzf \
  bat \
  xclip \
  gnome-tweaks \
  gnome-shell-extensions \
  dconf-cli \
  fonts-powerline

mkdir -p "$HOME/.local/bin"
if command -v fdfind >/dev/null 2>&1 && [[ ! -e "$HOME/.local/bin/fd" ]]; then
  ln -s "$(command -v fdfind)" "$HOME/.local/bin/fd"
fi
if command -v batcat >/dev/null 2>&1 && [[ ! -e "$HOME/.local/bin/bat" ]]; then
  ln -s "$(command -v batcat)" "$HOME/.local/bin/bat"
fi
