#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR/config"
TARGET="$HOME/.gitconfig"
LOCAL_TARGET="$HOME/.gitconfig.local"

if [[ ! -f "$SOURCE" ]]; then
    echo "Error: Git configuration not found at $SOURCE" >&2
    exit 1
fi

if [[ -f "$TARGET" && ! -L "$TARGET" && ! -e "$LOCAL_TARGET" ]]; then
    identity_name="$(git config --file "$TARGET" --get user.name || true)"
    identity_email="$(git config --file "$TARGET" --get user.email || true)"

    if [[ -n "$identity_name" && -n "$identity_email" ]]; then
        git config --file "$LOCAL_TARGET" user.name "$identity_name"
        git config --file "$LOCAL_TARGET" user.email "$identity_email"
        echo "Preserved Git identity in $LOCAL_TARGET"
    fi
fi

if [[ -e "$TARGET" && ! -L "$TARGET" ]]; then
    BACKUP="$TARGET.backup.$(date +%Y%m%d%H%M%S)"
    mv "$TARGET" "$BACKUP"
    echo "Backed up existing configuration to $BACKUP"
fi

ln -sfn "$SOURCE" "$TARGET"
echo "Linked $TARGET -> $SOURCE"

if [[ ! -f "$LOCAL_TARGET" ]]; then
    echo "Warning: Create $LOCAL_TARGET using $SCRIPT_DIR/config.local.example." >&2
fi
