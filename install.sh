#!/usr/bin/env bash
set -euo pipefail

# stow links into the parent of the current directory, so run from the repo.
cd "$(dirname "$0")"

echo "Stowing directories..."
# These must be real directories so stow links only the files this repo
# tracks, not the tool-managed state beside them. ~/.config/Cursor is
# Cursor's whole state directory on Linux.
mkdir -p ~/.cursor ~/.claude/skills ~/.config/Cursor/User
# -R restows: it also removes links to files deleted from the repo.
stow -R claude cursor git lsd nvim rex zsh

# Cursor reads its user settings from ~/.config/Cursor/User on Linux, which
# stow just linked. On macOS it reads ~/Library/Application Support/Cursor/User
# instead, so link the same two files there. A real file already in place is
# kept as <name>.bak.
if [[ "$(uname)" == Darwin ]]; then
  echo "Linking Cursor settings for macOS..."
  cursor_user="$HOME/Library/Application Support/Cursor/User"
  mkdir -p "$cursor_user"
  for f in settings.json keybindings.json; do
    if [[ -f "$cursor_user/$f" && ! -L "$cursor_user/$f" ]]; then
      mv "$cursor_user/$f" "$cursor_user/$f.bak"
    fi
    ln -sfn "$PWD/cursor/.config/Cursor/User/$f" "$cursor_user/$f"
  done
fi
