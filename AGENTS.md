# Agent Instructions for macOS Dotfiles Repository

This repository contains personal macOS configuration files (dotfiles) for development tools.

## Repository Structure

```
.
├── Brewfile      # Homebrew formulas, casks, and taps
├── install.sh    # Install and link all configurations
├── commands/     # Dependency setup and validation scripts
└── config/
    ├── zed/      # Zed settings and installer
    ├── zsh/      # Zsh configuration and installer
    ├── ghostty/  # Ghostty configuration and installer
    ├── git/      # Git settings, local identity example, and installer
    ├── opencode/ # opencode configuration, rules, and installer
    └── vim/      # Vim configuration, Dart ftplugin, and installer
```

## Setup/Install Commands

Install Homebrew dependencies explicitly:
```bash
brew bundle --file=Brewfile
```

Install all configurations from the repository root:
```bash
bash install.sh
```

Run individual installers when only one configuration is needed:
```bash
bash config/zed/install.sh
bash config/ghostty/install.sh
bash config/opencode/install.sh
bash config/git/install.sh
bash config/zsh/install.sh
bash config/vim/install.sh
```

Installers resolve paths relative to their own location and back up existing non-symlink paths before replacing them with symlinks. Dependency setup scripts are in `commands/`.

### Local Secrets and Identity

Store the Context7 key at `~/.config/opencode/context7-api-key` with permissions `600`. The tracked opencode configuration reads this file using `{file:...}` substitution; never copy the key into repository files. Restart opencode after changing its configuration.

Store Git name and email in `~/.gitconfig.local`, using `config/git/config.local.example` as a template. The main Git configuration includes this local file, which must remain untracked.

## Configuration Style Guidelines

### General Principles
- Keep configurations minimal and purposeful
- Prefer explicit settings over defaults
- Comment complex or non-obvious configurations
- Use consistent indentation (2 spaces for JSON, 4 for shell)

### JSON Files (Zed, opencode)
- Use 2-space indentation
- Use strict JSON syntax in `.json` files; trailing commas are only allowed in JSONC files
- Keep related settings grouped together
- Use descriptive keys; avoid abbreviations

### Shell Scripts
- Use `#!/bin/bash` shebang
- Quote all variable expansions: `"$VAR"`
- Use `set -euo pipefail` for scripts that should fail on error
- Prefer `[[ ]]` over `[ ]` for conditionals
- Check if directories/files exist before creating/linking

### Zsh Configuration
- Group related exports together
- Use uppercase for environment variables
- Add comments explaining non-obvious PATH additions
- Keep aliases simple and descriptive

## Validation

Run all available checks from the repository root:
```bash
bash commands/check.sh
```

The script validates JSON, Git configuration, Bash scripts, `.zshrc`, and Brewfile syntax, then runs ShellCheck when it is installed. Test installers against a temporary `HOME` before running them against the live environment.

## Git Workflow

- Keep commit messages minimalistic and simple - `git commit -m "message"` is sufficient
- Keep commits atomic (one logical change per commit)
- Test configuration changes before committing
- Be cautious with sensitive data (no SSH keys, tokens, etc.)

## Security Guidelines

- NEVER commit:
  - SSH private keys
  - API tokens or passwords
  - Personal IP addresses or hostnames
  - User-specific paths that won't work on other machines
- Use placeholder values for sensitive settings
- Document where users should insert their own values

## Dependencies

Tools configured in this repo:
- Homebrew formulas and casks declared in `Brewfile`
- Zed editor (https://zed.dev)
- Ghostty terminal (https://mitchellh.com/ghostty)
- Git and Git LFS
- Oh My Zsh (https://ohmyz.sh)
- nvm (Node Version Manager)
- pnpm
- opencode CLI
- Ollama (https://ollama.com)
- Vim (https://www.vim.org)

## Notes for AI Agents

- This is a configuration repository, not a software project
- No application build system is required; Homebrew dependencies are declared in `Brewfile`
- Run `bash commands/check.sh` before committing changes
- Prefer symlinking over copying when possible
- Test configuration changes and installers with a temporary `HOME`
