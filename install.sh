#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

bash "$ROOT_DIR/config/zed/install.sh"
bash "$ROOT_DIR/config/ghostty/install.sh"
bash "$ROOT_DIR/config/opencode/install.sh"
bash "$ROOT_DIR/config/git/install.sh"
bash "$ROOT_DIR/config/zsh/install.sh"
bash "$ROOT_DIR/config/vim/install.sh"
