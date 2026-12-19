# Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/). Deploy from this
directory:

```bash
stow .          # deploy (symlinks everything into $HOME)
stow -n .       # dry run — check for conflicts before stowing
stow -D .       # unstow
```

## zsh layout

- `~/.zshrc` is a **thin loader**: it only sources `~/.zshrc.hbnguyen`.
- `~/.zshrc.hbnguyen` is the real configuration (plugins, vi-mode, fzf keys,
  zoxide, aliases, PATH, `STARSHIP_CONFIG`).
- There is **no `ZDOTDIR` / `.zshenv`** in play — zsh reads `~/.zshrc`
  directly, so do not look for (or add) a `.zshenv`.

## macOS

```bash
brew install starship zoxide fzf neovim tmux universal-ctags
brew install --cask font-jetbrains-mono-nerd-font   # the old cask-fonts tap is deprecated; install the cask directly
brew install --cask aerospace wezterm               # optional: window manager + terminal
```

- `universal-ctags` is **required** for the ctags setup (`.config/ctags/user.ctags`,
  preloaded automatically): macOS ships BSD ctags at `/usr/bin/ctags`, which
  cannot read options files. Note u-ctags preloads `~/.config/ctags/*.ctags`,
  **not** `~/.ctags` (that is the exuberant-ctags convention).
- `eza` / `bat` / `fd` / `ripgrep` are optional — the zsh config detects them
  and only then enables colors and aliases.

## Ubuntu / Linux

```bash
sudo apt install -y zsh neovim tmux ripgrep fzf
# zoxide and starship install separately:
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
curl -sS https://starship.rs/install.sh | sh
# Ubuntu ships bat/fd under different names — symlink them so the aliases work:
mkdir -p ~/.local/bin
ln -s "$(which batcat)" ~/.local/bin/bat
ln -s "$(which fdfind)" ~/.local/bin/fd
```

## tmux

After first launch, install/update plugins from inside tmux (tpm):

- `Ctrl+b` then `I` — install plugins
- `Ctrl+b` then `U` — update plugins

## Neovim

LazyVim-based config in `.config/nvim/`; plugins auto-install on first
launch. `lazy-lock.json` is gitignored; `lazyvim.json` is tracked (LazyVim
convention).

## VS Code

`vscode/` mirrors the live user directory (`settings.json`,
`keybindings.json`, `snippets/`). Note: `keybindings.json` is **JSONC** —
comments are valid there, even though strict JSON linters flag them.