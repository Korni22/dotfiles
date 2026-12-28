#!/bin/bash
# Set up a new Mac: Homebrew, then mise, then everything in mise.toml
set -euo pipefail
cd "$(dirname "$0")"
# Same as .zshrc, so Homebrew stores its tap trust list where later shells look
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

[ -x /opt/homebrew/bin/brew ] || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

command -v mise > /dev/null || brew install mise
mise trust mise.toml
mise bootstrap
