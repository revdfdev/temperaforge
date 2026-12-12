#!/usr/bin/env bash
# Link the shared Claude Code setup from ~/.claude into every folder made by
# the Claude Parallel Accounts extension (account stores and window copies).
# Logins and skills/synced stay per account. Existing names are skipped, never
# overwritten. Rerun after opening a new project window.
set -euo pipefail

src="$HOME/.claude"
items=(CLAUDE.md settings.json statusline-context.sh commands rules)

link() { # target, link path
  if [ -e "$2" ] || [ -L "$2" ]; then
    [ "$(readlink "$2")" = "$1" ] || echo "skip (exists): $2"
  else
    ln -s "$1" "$2" && echo "linked: $2"
  fi
}

for dir in "$HOME"/.claude-windows/*/ "$HOME"/.claude-*/; do
  dir="${dir%/}"
  case "$dir" in "$HOME/.claude-windows"|"$HOME/.claude-shared") continue ;; esac
  [ -f "$dir/.credentials.json" ] || continue
  for item in "${items[@]}"; do
    [ -e "$src/$item" ] && link "$src/$item" "$dir/$item"
  done
  mkdir -p "$dir/skills"
  for skill in "$src"/skills/*; do
    [ -L "$skill" ] && link "$(readlink "$skill")" "$dir/skills/$(basename "$skill")"
  done
done
