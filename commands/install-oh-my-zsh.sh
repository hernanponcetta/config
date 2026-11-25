#!/bin/bash

set -euo pipefail

ZSH_DIR="$HOME/.oh-my-zsh"

if [[ -d "$ZSH_DIR" ]]; then
    echo "oh-my-zsh is already installed at $ZSH_DIR"
    exit 0
fi

echo "Installing oh-my-zsh..."
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" --unattended

echo "oh-my-zsh installation complete!"
