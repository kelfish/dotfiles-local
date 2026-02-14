#!/bin/bash
set -e

# =============================================================================
# Terminal Environment Bootstrap Script
# =============================================================================
# Sets up all prerequisites for the dotfiles-local terminal configuration.
# Run this on a fresh macOS install after cloning dotfiles and dotfiles-local.
#
# Usage:
#   cd ~/dotfiles-local && ./setup.sh
# =============================================================================

echo "==> Starting terminal environment setup..."

# -----------------------------------------------------------------------------
# 1. Homebrew
# -----------------------------------------------------------------------------
if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo "==> Homebrew already installed"
fi

# -----------------------------------------------------------------------------
# 2. Brew taps
# -----------------------------------------------------------------------------
echo "==> Adding brew taps..."
brew tap homebrew/autoupdate

# -----------------------------------------------------------------------------
# 3. Brew formulae
# -----------------------------------------------------------------------------
echo "==> Installing brew formulae..."
FORMULAE=(
  # dotfile management
  rcm

  # shell & plugins
  antidote
  fzf
  starship

  # version managers
  pyenv
  pyenv-virtualenv
  asdf

  # modern CLI replacements
  eza
  bat
  fd
  ripgrep
  git-delta
  zoxide
  tlrc

  # dev tools
  git
  gh
  lazygit
  direnv
  jq

  # cloud
  google-cloud-sdk
)

brew install "${FORMULAE[@]}"

# -----------------------------------------------------------------------------
# 4. Brew casks
# -----------------------------------------------------------------------------
echo "==> Installing brew casks..."
CASKS=(
  font-jetbrains-mono-nerd-font
  ngrok
)

brew install --cask "${CASKS[@]}"

# -----------------------------------------------------------------------------
# 5. fzf key bindings and completion
# -----------------------------------------------------------------------------
if [[ ! -f ~/.fzf.zsh ]]; then
  echo "==> Setting up fzf..."
  "$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc --no-bash --no-fish
fi

# -----------------------------------------------------------------------------
# 6. Symlinks via rcm
# -----------------------------------------------------------------------------
echo "==> Setting up dotfile symlinks..."
# rcm uses ~/.rcrc for config; set DOTFILES_DIRS to include both repos
env RCRC=/dev/null rcup -d "$HOME/dotfiles" -d "$HOME/dotfiles-local" -v

# -----------------------------------------------------------------------------
# 7. Ghostty config
# -----------------------------------------------------------------------------
GHOSTTY_CONFIG_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
if [[ -d "$GHOSTTY_CONFIG_DIR" ]] || mkdir -p "$GHOSTTY_CONFIG_DIR"; then
  echo "==> Configuring Ghostty..."
  echo "config-file = $HOME/dotfiles-local/ghostty.config" > "$GHOSTTY_CONFIG_DIR/config"
fi

# -----------------------------------------------------------------------------
# 8. Antidote plugin cache
# -----------------------------------------------------------------------------
echo "==> Pre-loading antidote plugins..."
if command -v antidote &>/dev/null; then
  source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
  antidote load "$HOME/dotfiles-local/zsh_plugins.txt" &>/dev/null || true
fi

# -----------------------------------------------------------------------------
# 9. Brew autoupdate
# -----------------------------------------------------------------------------
echo "==> Setting up brew autoupdate (every 24h)..."
brew autoupdate start 86400 --upgrade --cleanup --immediate

# -----------------------------------------------------------------------------
# 10. Keychain secrets
# -----------------------------------------------------------------------------
echo ""
echo "==> Keychain setup"
echo "   The following API keys need to be stored in macOS Keychain."
echo "   Press Enter to skip any you don't want to set now."
echo ""

read -rp "   OPENROUTER_API_KEY: " OPENROUTER_KEY
if [[ -n "$OPENROUTER_KEY" ]]; then
  security add-generic-password -a "$USER" -s "OPENROUTER_API_KEY" -w "$OPENROUTER_KEY" -U
  echo "   -> Stored in Keychain"
fi

# -----------------------------------------------------------------------------
# Done
# -----------------------------------------------------------------------------
echo ""
echo "==> Setup complete!"
echo ""
echo "   Next steps:"
echo "   1. Quit and reopen Ghostty"
echo "   2. Open a new terminal to verify everything loads"
echo "   3. Run 'starship preset --list' to change prompt theme"
echo "   4. Run 'lazygit' in any git repo to try the git TUI"
echo ""
