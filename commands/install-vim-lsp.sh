#!/bin/bash

set -euo pipefail

VIM_CONFIG_DIR="$HOME/.config/vim"
PLUGIN_DIR="$VIM_CONFIG_DIR/pack/plugins/start/lsp"

if [[ -d "$PLUGIN_DIR" ]]; then
    echo "yegappan/lsp is already installed at $PLUGIN_DIR"
    exit 0
fi

mkdir -p "$(dirname "$PLUGIN_DIR")"

echo "Cloning yegappan/lsp plugin..."
git clone --depth 1 https://github.com/yegappan/lsp "$PLUGIN_DIR"

echo "Setup complete! Configure LSP in config/vim/vimrc and run bash config/vim/install.sh."
