#!/bin/sh
# AV cloud dotfiles (config panel: kind `script`, path `av.sh`). av-dotfiles runs this
# from its checkout in ~/.dotfiles on the coordinator and in the sandbox image, on Linux and
# with no login environment. Applies only the `agents` dotfile group (mise.agents.toml).
set -eu
mise=$HOME/.local/bin/mise
[ -x "$mise" ] || curl -fsSL https://mise.run | sh
# mise.toml's sources and dotfiles.root are ~/dotfiles.
ln -sfn "$(pwd)" "$HOME/dotfiles"
cd "$HOME/dotfiles"
MISE_TRUSTED_CONFIG_PATHS=$HOME/dotfiles "$mise" -E agents bootstrap dotfiles apply --force --yes
