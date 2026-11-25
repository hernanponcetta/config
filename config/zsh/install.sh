#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/.zshrc"
TARGET="$HOME/.zshrc"

if [[ ! -f "$SOURCE" ]]; then
    echo "Error: Configuration file not found at $SOURCE" >&2
    exit 1
fi

if [[ -e "$TARGET" && ! -L "$TARGET" ]]; then
    BACKUP="$TARGET.backup.$(date +%Y%m%d%H%M%S)"
    mv "$TARGET" "$BACKUP"
    echo "Backed up existing configuration to $BACKUP"
fi

ln -sfn "$SOURCE" "$TARGET"
echo "Linked $TARGET -> $SOURCE"
