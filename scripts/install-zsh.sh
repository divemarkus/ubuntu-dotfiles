#!/usr/bin/env bash
set -euo pipefail

sudo DEBIAN_FRONTEND=noninteractive apt install -y zsh git curl

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "Oh My Zsh is already installed."
fi

p10k_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [[ ! -d "$p10k_dir" ]]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$p10k_dir"
else
  echo "Powerlevel10k is already installed."
fi

zsh_path="$(command -v zsh)"
if [[ "$SHELL" != "$zsh_path" ]]; then
  chsh -s "$zsh_path" || echo "Could not change default shell automatically. Run: chsh -s $zsh_path"
fi
