#!/bin/bash

set -euo pipefail

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
PLUGIN_DIR="$ZSH_CUSTOM/plugins/zsh-autosuggestions"

if [[ ! -d "$ZSH_CUSTOM" ]]; then
    echo "Error: Oh My Zsh custom directory not found at $ZSH_CUSTOM"
    echo "Please install Oh My Zsh first: ./commands/install-oh-my-zsh.sh"
    exit 1
fi

if [[ -d "$PLUGIN_DIR" ]]; then
    echo "zsh-autosuggestions is already installed at $PLUGIN_DIR"
    exit 0
fi

echo "Cloning zsh-autosuggestions plugin..."
git clone https://github.com/zsh-users/zsh-autosuggestions "$PLUGIN_DIR"

echo "Setup complete! The plugin is enabled in config/zsh/.zshrc."
echo "Restart your terminal or run 'source ~/.zshrc' to activate."
