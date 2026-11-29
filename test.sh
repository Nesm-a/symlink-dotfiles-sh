#!/usr/bin/env bash
set -e
d=$(mktemp -d); trap 'rm -rf "$d"' EXIT
echo "old" > "$d/.aliases"
./link.sh "$d" > "$d/out1"
[ -L "$d/.aliases" ] && [ -L "$d/.gitconfig" ] || { echo "links missing"; exit 1; }
[ "$(cat "$d/.dotfiles-backup/.aliases")" = "old" ] || { echo "backup missing"; exit 1; }
./link.sh "$d" > "$d/out2"
[ "$(grep -c '^ok' "$d/out2")" = 2 ] || { echo "second run should change nothing"; exit 1; }
echo ok
