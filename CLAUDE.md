# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles extending [thoughtbot/dotfiles](https://github.com/thoughtbot/dotfiles), managed with [rcm](https://github.com/thoughtbot/rcm). The base dotfiles live at `~/dotfiles/` (upstream, do not modify) and this repo lives at `~/dotfiles-local/` with local overrides.

rcm merges both directories and creates symlinks in `$HOME`. Files here with a `.local` suffix override/extend their counterparts in thoughtbot/dotfiles.

## Key Commands

- **Bootstrap a fresh machine:** `cd ~/dotfiles-local && ./setup.sh`
- **Re-sync symlinks after adding/renaming files:** `rcup -d ~/dotfiles -d ~/dotfiles-local -v`
- **Add a new dotfile:** place it in this repo, then run `rcup` to symlink it
- **Store a secret in Keychain:** `security add-generic-password -a "$USER" -s "KEY_NAME" -w "value" -U`

## Architecture

### How rcm works with this repo

Files named `foo.local` in this repo get symlinked to `~/.foo.local`. The base thoughtbot/dotfiles sources `*.local` files automatically (e.g. `~/.zshrc` sources `~/.zshrc.local`). Files without `.local` suffix (like `starship.toml`, `ghostty.config`) are referenced via explicit paths in other config.

### Shell loading order

1. `zshenv.local` — early env (ensures `.zprofile` loads for non-login shells)
2. `zshrc.local` — main shell config: PATH, pyenv/nvm init, antidote plugin loading, aliases, tool inits (zoxide, direnv, fzf, starship)
3. `zsh_plugins.txt` — antidote plugin manifest (oh-my-zsh plugins, nvm lazy-loading, completions, syntax highlighting)
4. `aliases.local` — sourced by thoughtbot's zshrc (overridden by aliases in `zshrc.local`)

### Secrets management

API keys are stored in macOS Keychain and retrieved at shell init via `security find-generic-password`. Never hardcode secrets in dotfiles — use the Keychain pattern from `zshrc.local`.

### Config files referenced by path (not symlinked to $HOME)

- `starship.toml` — referenced via `STARSHIP_CONFIG` env var in `zshrc.local`
- `ghostty.config` — referenced via Ghostty's `config-file` directive (set up by `setup.sh`)
- `hammerspoon/` — window management (uses WindowHalfsAndThirds spoon); note: `init.lua` symlink is currently broken (self-referencing)

### Editor

Default editor is `zed --wait` (falls back to `vim` over SSH).

### Git

Uses `delta` as the pager with side-by-side diffs and gruvbox-dark syntax theme. Merge conflict style is `zdiff3`.
