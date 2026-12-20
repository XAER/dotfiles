<div align="center">

# dotfiles

**My shell, prompt and editor. The same on macOS and Linux.**<br>
zsh, Starship and LazyVim, set up with one script.

</div>

<br>

## What's inside

| Path | What it is |
| --- | --- |
| `zsh/zshrc` | One zsh config for macOS and Linux: autosuggestions, syntax highlighting, fzf, zoxide, nvm, history |
| `starship/starship.toml` | Starship prompt, a Catppuccin powerline with a purple-to-pink gradient |
| `nvim/` | [LazyVim](https://www.lazyvim.org) config, plugin versions pinned in `lazy-lock.json` |
| `Brewfile` | macOS packages |
| `install.sh` | Symlinks everything into place, backing up what it replaces |

## Quick start

```sh
git clone https://github.com/XAER/dotfiles.git ~/dotfiles
cd ~/dotfiles
brew bundle      # macOS only
./install.sh
exec zsh
```

Then open `nvim` and run `:Lazy restore` to get the exact plugin versions.

Existing files are moved to `~/.dotfiles_backup/<timestamp>/`, so nothing is
lost, and running the script twice is safe.

**Linux:** install these first with your package manager: `zsh`, `starship`,
`neovim` (0.11.2 or newer), `ripgrep`, `fd`, `bat`, `fzf`, `zoxide`, `eza`.

**Font:** the prompt needs a [Nerd Font](https://www.nerdfonts.com) set in your
terminal. The Brewfile installs JetBrains Mono Nerd Font.

## Per-machine settings

Anything that belongs to one machine only (work aliases, internal hosts,
tokens) goes in `~/.zshrc.local`. `install.sh` creates it empty, `zshrc` loads
it, and it is never committed.

## Updating

The files in your home are symlinks into this repo, so edit them where they
are, then:

```sh
cd ~/dotfiles && git add -A && git commit -m "..." && git push   # on one machine
cd ~/dotfiles && git pull                                        # on the others
```

If `nvim/lazy-lock.json` changed, run `:Lazy restore` in Neovim.
