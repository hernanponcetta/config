#!/bin/bash

set -e

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
PLUGIN_DIR="$ZSH_CUSTOM/plugins/zsh-autosuggestions"
ZSHRC="$HOME/.zshrc"

if [[ ! -d "$ZSH_CUSTOM" ]]; then
    echo "Error: Oh My Zsh custom directory not found at $ZSH_CUSTOM"
    echo "Please install Oh My Zsh first: ./commands/install-oh-my-zsh.sh"
    exit 1
fi

if [[ -d "$PLUGIN_DIR" ]]; then
    echo "zsh-autosuggestions is already installed at $PLUGIN_DIR"
else
    echo "Cloning zsh-autosuggestions plugin..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$PLUGIN_DIR"
    echo "Plugin installed successfully"
fi

if [[ ! -f "$ZSHRC" ]]; then
    echo "Error: .zshrc not found at $ZSHRC"
    exit 1
fi

if grep -q "zsh-autosuggestions" "$ZSHRC"; then
    echo "zsh-autosuggestions is already enabled in .zshrc"
else
    echo "Adding zsh-autosuggestions to plugins in .zshrc..."
    
    if grep -q "^plugins=(" "$ZSHRC"; then
        sed -i '' 's/plugins=(/plugins=(\n    zsh-autosuggestions/' "$ZSHRC"
        echo "Plugin added to .zshrc"
    else
        echo "Warning: Could not find plugins=() in .zshrc"
        echo "Please add 'zsh-autosuggestions' to your plugins manually"
    fi
fi

echo ""
echo "Setup complete! Restart your terminal or run 'source ~/.zshrc' to activate."
