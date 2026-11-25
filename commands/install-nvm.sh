#!/bin/bash

set -euo pipefail

NVM_DIR="$HOME/.nvm"

if [[ -d "$NVM_DIR" ]]; then
    echo "nvm is already installed at $NVM_DIR"
    exit 0
fi

echo "Installing nvm..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash

echo ""
echo "nvm installation complete!"
echo ""
echo "To start using nvm, either:"
echo "  1. Restart your terminal, or"
echo "  2. Run: source ~/.nvm/nvm.sh"
