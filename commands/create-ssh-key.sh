#!/bin/bash

set -euo pipefail

KEY_NAME="${1:-id_ed25519}"
KEY_PATH="$HOME/.ssh/$KEY_NAME"

if [[ -f "$KEY_PATH" ]]; then
    echo "Key already exists: $KEY_PATH"
    exit 1
fi

mkdir -p "$HOME/.ssh"

ssh-keygen -t ed25519 -f "$KEY_PATH" -C "$(whoami)@$(hostname)"

echo ""
echo "Key created: $KEY_PATH"
echo "Public key:"
cat "${KEY_PATH}.pub"
