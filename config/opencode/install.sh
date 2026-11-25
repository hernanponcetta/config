#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.config/opencode"
SECRET_FILE="$TARGET_DIR/context7-api-key"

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
        if [[ "$target" == "$TARGET_DIR/opencode.json" && -f "$backup" ]]; then
            chmod 600 "$backup"
        fi
        echo "Backed up existing configuration to $backup"
    fi

    ln -sfn "$source" "$target"
    echo "Linked $target -> $source"
}

link_path "$SCRIPT_DIR/opencode.json" "$TARGET_DIR/opencode.json"
link_path "$SCRIPT_DIR/tui.json" "$TARGET_DIR/tui.json"
link_path "$SCRIPT_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md"
link_path "$SCRIPT_DIR/rules" "$TARGET_DIR/rules"

if [[ -f "$SECRET_FILE" ]]; then
    chmod 600 "$SECRET_FILE"
else
    echo "Warning: Create $SECRET_FILE with permissions 600 to use Context7." >&2
fi
