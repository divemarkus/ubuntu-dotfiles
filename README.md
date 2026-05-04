# ubuntu-dotfiles

Opinionated Ubuntu workstation bootstrap for a GNOME desktop, developer tools,
daily apps, Zsh, Powerlevel10k, and Stow-managed dotfiles.

## What It Installs

- Base CLI tools: Git, curl, wget, build tools, tmux, Neovim, ripgrep, fd, fzf,
  bat, jq, htop, btop, tree
- Developer tools: Docker Engine, Docker Compose plugin, VS Code, Python, Node,
  npm
- Desktop apps: Google Chrome, VLC, Signal, KeePassXC
- Shell: Zsh, Oh My Zsh, Powerlevel10k
- Desktop tuning: GNOME dconf settings and extension list
- Dotfiles: Zsh, Git, SSH, tmux, Neovim, XDG user dirs

## Quick Start

```bash
git clone <your-repo-url> ~/repos/ubuntu-dotfiles
cd ~/repos/ubuntu-dotfiles
chmod +x bootstrap.sh scripts/*.sh packages/*.sh
./bootstrap.sh
```

Reboot after the bootstrap finishes. Docker group membership and shell changes
usually need a new login session.

## Structure

```text
ubuntu-dotfiles/
├── bootstrap.sh
├── packages/
│   ├── base.sh
│   ├── dev.sh
│   └── apps.sh
├── scripts/
│   ├── apply-dotfiles.sh
│   ├── apply-gnome.sh
│   ├── backup-dconf.sh
│   ├── install-chrome.sh
│   ├── install-docker.sh
│   ├── install-fonts.sh
│   ├── install-keepassxc.sh
│   ├── install-vscode.sh
│   └── install-zsh.sh
├── dotfiles/
│   ├── config/
│   ├── git/
│   ├── ssh/
│   └── zsh/
├── gnome/
│   ├── dconf-settings.conf
│   └── extensions.txt
└── assets/
    ├── fonts/
    └── wallpapers/
```

## Running Individual Pieces

```bash
bash packages/base.sh
bash packages/dev.sh
bash packages/apps.sh
bash scripts/install-zsh.sh
bash scripts/apply-dotfiles.sh
bash scripts/apply-gnome.sh
```

## Dotfiles

Dotfiles are managed with GNU Stow. Each directory under `dotfiles/` is a Stow
package. To apply all packages:

```bash
bash scripts/apply-dotfiles.sh
```

To apply one package manually:

```bash
cd dotfiles
stow --target="$HOME" --restow zsh
```

If Stow reports a conflict, move or back up the existing file in your home
directory, then run the command again.

## GNOME

`scripts/apply-gnome.sh` loads `gnome/dconf-settings.conf` and enables already
installed extensions listed in `gnome/extensions.txt`.

GNOME settings and extension IDs vary across Ubuntu releases. Treat the included
settings as a practical baseline, not a universal truth. After tuning your
desktop, export your current settings with:

```bash
bash scripts/backup-dconf.sh
```

## Fonts

Powerlevel10k looks best with a Nerd Font. Add Meslo Nerd Font `.ttf` files to
`assets/fonts/`, then run:

```bash
bash scripts/install-fonts.sh
```

## Secrets

KeePassXC is installed, but no database or private keys are stored in this repo.
Keep secrets out of Git. The SSH config is a convenience template only.

## Notes

- `bootstrap.sh` exits if the detected distro is not Ubuntu.
- Chrome and VS Code are installed from vendor apt repositories/packages.
- Signal is installed through Flatpak from Flathub.
- Docker adds the current user to the `docker` group; log out and back in before
  using Docker without `sudo`.
