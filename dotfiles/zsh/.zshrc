export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  docker
  docker-compose
  fzf
  history
  sudo
)

source "$ZSH/oh-my-zsh.sh"

export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export PATH="$HOME/.local/bin:$PATH"

alias ll="ls -alF"
alias la="ls -A"
alias l="ls -CF"
alias gs="git status --short"
alias gd="git diff"
alias gl="git log --oneline --decorate --graph -20"
alias vim="nvim"

if command -v bat >/dev/null 2>&1; then
  alias cat="bat --paging=never"
elif command -v batcat >/dev/null 2>&1; then
  alias cat="batcat --paging=never"
fi

if command -v fzf >/dev/null 2>&1; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh 2>/dev/null || true
  source /usr/share/doc/fzf/examples/completion.zsh 2>/dev/null || true
fi

[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"
