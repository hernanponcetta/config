#!/bin/bash

set -euo pipefail

if command -v ollama > /dev/null 2>&1; then
    echo "ollama is already installed at $(command -v ollama)"
    exit 0
fi

echo "Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

echo "Ollama installation complete!"
