#!/usr/bin/env bash
set -euo pipefail
src="$HOME/.claude"
for dir in "$HOME"/.claude-windows/*/ "$HOME"/.claude-*/; do
  dir="$(dirname "$dir")/$(basename "$dir")"
  case "$dir" in "$HOME/.claude-windows"|"$HOME/.claude-shared") continue;; esac
  [ -f "$dir/.credentials.json" ] || continue
  for item in CLAUDE.md settings.json statusline-context.sh commands rules; do
    [ -e "$src/$item" ] || continue
    dst="$dir/$item"
    if [ -e "$dst" ] || [ -L "$dst" ]; then echo "skip: $dst exists"
    else ln -s "$src/$item" "$dst"; echo "linked: $dst"; fi
  done
  mkdir -p "$dir/skills"
  for skill in "$src"/skills/*; do
    [ -L "$skill" ] || continue
    dst="$dir/skills/$(basename "$skill")"
    [ -e "$dst" ] || [ -L "$dst" ] || ln -s "$(readlink "$skill")" "$dst"
  done
done
