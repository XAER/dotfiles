#!/usr/bin/env bash
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"
B="$HOME/.dotfiles_backup/$(date +%Y%m%d-%H%M%S)"

link() {  # link <file nel repo> <destinazione>
  mkdir -p "$(dirname "$2")"
  [[ "$(readlink "$2" 2>/dev/null)" == "$D/$1" ]] && return
  if [[ -e "$2" || -L "$2" ]]; then mkdir -p "$B"; mv "$2" "$B/"; fi
  ln -s "$D/$1" "$2" && echo "link $2"
}

link zsh/zshrc              ~/.zshrc
link starship/starship.toml ~/.config/starship.toml
link nvim                   ~/.config/nvim
[[ -f ~/.zshrc.local ]] || touch ~/.zshrc.local
