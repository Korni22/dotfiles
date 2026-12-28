# dotfiles

This repository manages my personal configuration for: iTerm, git and zsh

## Install

```bash
# Clone this repository
git clone git@github.com:korni22/dotfiles.git ~/.dotfiles

# Install Homebrew and mise, then apply mise.toml
bash ~/.dotfiles/setup.sh
```

## Update

- `mise bootstrap --dry-run` previews changes, `mise bootstrap` applies them
- `bin/brewfile-sync` rewrites the `Brewfile` from what is installed. A LaunchAgent runs it daily; commit the diff yourself
