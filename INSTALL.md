# Fresh macOS Setup

## Prerequisites

- macOS on Apple Silicon
- [Ghostty](https://ghostty.org) terminal installed
- SSH key added to GitHub (`ssh -T git@github.com` to verify)

## 1. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
```

## 2. Clone repos

```bash
git clone git@github.com:thoughtbot/dotfiles.git ~/dotfiles
git clone git@github.com:kelfish/dotfiles-local.git ~/dotfiles-local
```

## 3. Run setup

```bash
cd ~/dotfiles-local && ./setup.sh
```

This installs all brew formulae and casks, sets up symlinks via [rcm](https://github.com/thoughtbot/rcm), configures Ghostty, pre-loads antidote plugins, enables brew autoupdate, and prompts for any API keys to store in macOS Keychain.

## 4. Restart Ghostty

Quit and reopen Ghostty. The new font, theme, and prompt should all be active.

## What gets installed

### Shell

| Component | Purpose |
|---|---|
| [antidote](https://getantidote.github.io/) | zsh plugin manager |
| [starship](https://starship.rs/) | Cross-shell prompt (gruvbox-rainbow preset) |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Smart directory jumper (`z` command) |
| [direnv](https://direnv.net/) | Per-directory environment variables |

### Modern CLI replacements

| Command | Replaces | Notes |
|---|---|---|
| `eza` | `ls` | Aliased as `ls` and `lt` (tree view) |
| `bat` | `cat` | Aliased as `cat`, syntax highlighting |
| `fd` | `find` | Faster, respects .gitignore |
| `ripgrep` (`rg`) | `grep` | Faster, respects .gitignore |
| `delta` | git diff pager | Side-by-side, syntax highlighted diffs |
| `tldr` | `man` | Simplified command examples |

### Dev tools

| Tool | Purpose |
|---|---|
| [pyenv](https://github.com/pyenv/pyenv) | Python version management |
| nvm (via antidote) | Node version management (lazy loaded) |
| [lazygit](https://github.com/jesseduffield/lazygit) | Terminal UI for git |
| [gh](https://cli.github.com/) | GitHub CLI |
| [direnv](https://direnv.net/) | Auto-load project .envrc files |

### Fonts and appearance

- **JetBrains Mono Nerd Font** — configured in Ghostty
- **Catppuccin Macchiato** — Ghostty colour theme
- **Gruvbox Rainbow** — Starship prompt preset

## File structure

```
~/dotfiles/                  # thoughtbot/dotfiles (do not modify)
~/dotfiles-local/            # Your local customisations
  ├── setup.sh               # Bootstrap script (this guide)
  ├── zshrc.local            # Shell config
  ├── zsh_plugins.txt        # Antidote plugin list
  ├── starship.toml          # Prompt config
  ├── ghostty.config         # Terminal config
  ├── gitconfig.local        # Git config (delta, user info)
  ├── zshenv.local           # Early shell env
  └── INSTALL.md             # This file
```

## Post-setup

- Change Starship preset: `starship preset --list` then `starship preset <name> -o ~/dotfiles-local/starship.toml`
- Add API keys to Keychain: `security add-generic-password -a "$USER" -s "KEY_NAME" -w "value" -U`
- Check brew autoupdate: `brew autoupdate status`
- View brew update logs: `brew autoupdate logs`
