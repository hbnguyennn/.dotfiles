# ~/.zshrc — thin loader (stowed from ~/.dotfiles).
#
# The real configuration lives in ~/.zshrc.hbnguyen (same repo, stowed
# alongside this file): plugins, history, completions, fzf, zoxide,
# starship (via STARSHIP_CONFIG), nvm, aliases, PATH.
#
# The previous inline config (superseded Oct 2026) is preserved in git
# history; everything it did is covered by .zshrc.hbnguyen, with $HOME
# instead of hardcoded /Users/hoangnguyen paths.
#
# No ZDOTDIR is used: zsh reads ~/.zshrc, which sources the config above.

[[ -f "$HOME/.zshrc.hbnguyen" ]] && source "$HOME/.zshrc.hbnguyen"
