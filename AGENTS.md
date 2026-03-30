# Agent Instructions for macOS Dotfiles Repository

This repository contains personal macOS configuration files (dotfiles) for development tools.

## Repository Structure

```
config/
├── zed/          # Zed editor settings
├── zsh/          # Zsh shell configuration (.zshrc)
├── ghostty/      # Ghostty terminal emulator config
└── opencode/     # opencode CLI configuration
```

## Setup/Install Commands

Install all configurations:
```bash
# Run individual install scripts
bash config/zed/install.sh
bash config/ghostty/install.sh
bash config/opencode/install.sh

# Or manually symlink configs to their expected locations
```

## Configuration Style Guidelines

### General Principles
- Keep configurations minimal and purposeful
- Prefer explicit settings over defaults
- Comment complex or non-obvious configurations
- Use consistent indentation (2 spaces for JSON, 4 for shell)

### JSON Files (Zed, opencode)
- Use 2-space indentation
- Include trailing commas in multi-line objects
- Keep related settings grouped together
- Use descriptive keys; avoid abbreviations

### Shell Scripts
- Use `#!/bin/bash` shebang
- Quote all variable expansions: `"$VAR"`
- Use `set -e` for scripts that should fail on error
- Prefer `[[ ]]` over `[ ]` for conditionals
- Check if directories/files exist before creating/linking

### Zsh Configuration
- Group related exports together
- Use uppercase for environment variables
- Add comments explaining non-obvious PATH additions
- Keep aliases simple and descriptive

## Validation

### JSON Validation
```bash
# Validate JSON syntax
python3 -m json.tool < config/zed/settings.json > /dev/null && echo "Valid JSON"
```

### Shell Script Validation
```bash
# Check shell script syntax
bash -n config/zsh/.zshrc
bash -n config/zed/install.sh
```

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
- Zed editor (https://zed.dev)
- Ghostty terminal (https://mitchellh.com/ghostty)
- Oh My Zsh (https://ohmyz.sh)
- nvm (Node Version Manager)
- pnpm
- opencode CLI

## Notes for AI Agents

- This is a configuration repository, not a software project
- No build system, tests, or package managers
- Changes should be validated manually
- Prefer symlinking over copying when possible
- Test configuration changes in a fresh environment when possible
