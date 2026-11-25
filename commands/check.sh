#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

JSON_FILES=(
    "$ROOT_DIR/config/zed/settings.json"
    "$ROOT_DIR/config/opencode/tui.json"
    "$ROOT_DIR/config/opencode/opencode.json"
)

GIT_CONFIG_FILES=(
    "$ROOT_DIR/config/git/config"
    "$ROOT_DIR/config/git/config.local.example"
)

SHELL_SCRIPTS=(
    "$ROOT_DIR/install.sh"
    "$ROOT_DIR"/commands/*.sh
    "$ROOT_DIR"/config/*/install.sh
)

for file in "${JSON_FILES[@]}"; do
    python3 -m json.tool "$file" > /dev/null
done

for file in "${GIT_CONFIG_FILES[@]}"; do
    git config --no-includes --file "$file" --list > /dev/null
done

for script in "${SHELL_SCRIPTS[@]}"; do
    bash -n "$script"
done

zsh -n "$ROOT_DIR/config/zsh/.zshrc"

if command -v brew > /dev/null 2>&1; then
    HOMEBREW_NO_AUTO_UPDATE=1 brew bundle list --file="$ROOT_DIR/Brewfile" > /dev/null
else
    echo "Homebrew not installed; skipping Brewfile validation."
fi

if command -v shellcheck > /dev/null 2>&1; then
    shellcheck "${SHELL_SCRIPTS[@]}"
else
    echo "ShellCheck not installed; skipping shell linting."
fi

echo "All available checks passed."
