#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.config/vim"

mkdir -p "$TARGET_DIR"

link_path() {
    local source="$1"
    local target="$2"

    if [[ ! -e "$source" ]]; then
        echo "Error: Configuration path not found at $source" >&2
        exit 1
    fi

    if [[ -e "$target" && ! -L "$target" ]]; then
        local backup="$target.backup.$(date +%Y%m%d%H%M%S)"
        mv "$target" "$backup"
        echo "Backed up existing configuration to $backup"
    fi

    ln -sfn "$source" "$target"
    echo "Linked $target -> $source"
}

link_path "$SCRIPT_DIR/vimrc" "$TARGET_DIR/vimrc"
link_path "$SCRIPT_DIR/after" "$TARGET_DIR/after"

if [[ -e "$HOME/.vimrc" ]]; then
    echo "Warning: $HOME/.vimrc exists and overrides $TARGET_DIR/vimrc." >&2
fi
