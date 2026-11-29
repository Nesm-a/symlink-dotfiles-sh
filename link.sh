#!/usr/bin/env bash
# Symlink every file in ./files into a target directory (default $HOME), backing up anything in the way.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)/files"
dest="${1:-$HOME}"
backup="$dest/.dotfiles-backup"
shopt -s dotglob nullglob
for f in "$src"/*; do
  name=$(basename "$f")
  target="$dest/$name"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$f" ]; then
    echo "ok       $name"; continue
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    mkdir -p "$backup"; mv "$target" "$backup/$name"; echo "backup   $name"
  fi
  ln -s "$f" "$target"; echo "linked   $name"
done
