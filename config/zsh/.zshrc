# Homebrew first so its binaries are not shadowed by system binaries.
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    git
    zsh-autosuggestions
)

if [[ -f "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
fi

# Node Version Manager
export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

# User Python tools
export PATH="$HOME/Library/Python/3.9/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Homebrew GNU utilities and Qt 5
export PATH="/opt/homebrew/opt/diffutils/libexec/gnubin:$PATH"
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
export PATH="/opt/homebrew/opt/qt@5/bin:$PATH"

# Aliases
alias ls="ls -l"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Locally installed tools
[[ -f "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"

# Dart and Flutter
export PATH="$PATH:$HOME/.pub-cache/bin"
[[ -f "$HOME/.dart-cli-completion/zsh-config.zsh" ]] && source "$HOME/.dart-cli-completion/zsh-config.zsh"

# LM Studio CLI
export PATH="$PATH:$HOME/.lmstudio/bin"

# Unity CLI
[[ -f "$HOME/.unity/env" ]] && source "$HOME/.unity/env"

# Meta VR CLI
export PATH="$HOME/.metavr/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/hernan/.local/bin:$PATH"

# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end
