#!/usr/bin/env bash
set -euo pipefail

# stow links into the parent of the current directory, so run from the repo.
cd "$(dirname "$0")"

echo "Stowing directories..."
# ~/.cursor and ~/.claude must be real directories so stow links only the
# files this repo tracks, not the tool-managed state beside them.
mkdir -p ~/.cursor ~/.claude
stow claude
stow cursor
stow git
stow lsd
stow nvim
stow rex
stow zsh
