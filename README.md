-

# 🧱 Repo: `ubuntu-dotfiles`

## 📁 Structure

```bash
ubuntu-dotfiles/
├── bootstrap.sh
├── packages/
│   ├── base.sh
│   ├── dev.sh
│   ├── apps.sh
├── dotfiles/
│   ├── zsh/
│   ├── git/
│   ├── ssh/
│   └── config/
├── gnome/
│   ├── dconf-settings.conf
│   ├── extensions.txt
├── scripts/
│   ├── install-docker.sh
│   ├── install-vscode.sh
│   ├── install-chrome.sh
│   ├── install-keepassxc.sh
├── assets/
│   ├── wallpapers/
│   └── fonts/
└── README.md
```

---

# 🚀 Bootstrap Entry Point

```bash
#!/usr/bin/env bash
set -e

echo "[+] Updating system..."
sudo apt update && sudo apt upgrade -y

echo "[+] Installing base packages..."
bash packages/base.sh

echo "[+] Installing dev tools..."
bash packages/dev.sh

echo "[+] Installing apps..."
bash packages/apps.sh

echo "[+] Installing Oh My Zsh + Powerlevel10k..."
bash scripts/install-zsh.sh

echo "[+] Applying dotfiles..."
bash scripts/apply-dotfiles.sh

echo "[+] Applying GNOME config..."
bash scripts/apply-gnome.sh

echo "[+] Done. Reboot recommended."
```

---

# 🧰 Base Packages

```bash
sudo apt install -y \
  curl wget git unzip build-essential \
  zsh stow tmux neovim \
  htop btop tree ripgrep fd-find \
  gnome-tweaks gnome-shell-extensions \
  fonts-powerline
```

---

# 🧑‍💻 Dev Stack

```bash
# Docker
bash scripts/install-docker.sh

# VS Code
bash scripts/install-vscode.sh

# Optional CLI tooling
sudo snap install code --classic || true
```

👉 VS Code:

* Visual Studio Code

---

# 📦 Apps (Desktop + Daily Use)

```bash
# Chrome
bash scripts/install-chrome.sh

# VLC
sudo apt install -y vlc

# Signal
flatpak install flathub org.signal.Signal -y

# KeePassXC
bash scripts/install-keepassxc.sh
```

Entities:

* Google Chrome
* VLC media player
* Signal
* KeePassXC
* VS Code

---

# 🐚 Zsh + Powerlevel10k

### Install script (`install-zsh.sh`)

```bash
#!/usr/bin/env bash

chsh -s $(which zsh)

# Oh My Zsh
RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Powerlevel10k
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# Set theme
sed -i 's/ZSH_THEME=.*/ZSH_THEME="powerlevel10k\/powerlevel10k"/' ~/.zshrc
```

👉 Powerlevel10k

---

# 🔗 Dotfiles (via GNU Stow)

Example:

```bash
dotfiles/
├── zsh/.zshrc
├── git/.gitconfig
├── ssh/.ssh/config
```

Apply:

```bash
stow dotfiles
```

👉 GNU Stow

---

# 🖥️ GNOME Desktop Configuration

## Apply script

```bash
#!/usr/bin/env bash

# Apply dconf settings
dconf load / < gnome/dconf-settings.conf

# Install extensions
while read ext; do
  gnome-extensions install "$ext" || true
done < gnome/extensions.txt
```

---

## Recommended GNOME Extensions

Use:

* Extension Manager

Extensions list:

```txt
dash-to-dock
blur-my-shell
appindicator
just-perfection
system-monitor
```

---

## Desktop tuning (included in dconf)

You’ll want:

* Dark theme
* Dock always visible
* Workspace hotkeys
* Disable animations (performance)
* Top bar system stats (optional)

---

# 🔐 Secrets (KeePassXC + optional GPG)

### Install

```bash
sudo apt install -y keepassxc
```

### Suggested workflow

* Store DB locally (sync via your own method)
* Use:

  * Browser plugin
  * SSH agent integration

Optional:

```bash
sudo apt install -y gnupg
```

---

# 🎨 Fonts (Powerlevel10k requirement)

Install Meslo Nerd Font:

```bash
mkdir -p ~/.local/share/fonts
cp assets/fonts/* ~/.local/share/fonts/
fc-cache -fv
```

---

# 🧠 Opinionated Enhancements (for your workflow)

This is where I tailor it to you:

### 🔹 Add system observability (local, no SaaS)

```bash
sudo apt install -y btop nvtop
```

---

### 🔹 Add container dev UX

```bash
sudo apt install docker-compose-plugin
```

---

### 🔹 Add local LLM tooling (fits your ML exploration)

Optional:

* Ollama
* LM Studio (if you want GUI)

---

### 🔹 Add SSH productivity

```bash
~/.ssh/config:
Host *
  AddKeysToAgent yes
  IdentityFile ~/.ssh/id_ed25519
```

---

### 🔹 Add tmux (session persistence)

---

# ⚠️ Things to be aware of

* GNOME config may break across versions
* Extensions must be installed separately
* Chrome + Signal via different package systems (apt vs flatpak)

---

# 🚀 What this gives you

After running:

```bash
git clone <your-repo>
cd ubuntu-dotfiles
./bootstrap.sh
```

You get:

* Fully configured shell (Zsh + p10k)
* GNOME desktop tuned
* Dev environment ready
* Apps installed
* Secrets ready (KeePassXC)
* Reproducible setup

---

