#!/usr/bin/env bash
set -euo pipefail

# Manual fallback for the memory-repo half of the save ritual.
# Normally your agent runs the full ritual (see AGENTS.md); use this
# when you want to commit and push memory yourself.
#
# Usage:
#   save.sh            show status and the pre-commit checklist
#   save.sh --commit   commit and push the memory repo

MEMORY_DIR="${MEMORY_DIR:-$HOME/agent-memory}"

if [ ! -d "$MEMORY_DIR/.git" ]; then
  echo "Memory repo not found at $MEMORY_DIR (set MEMORY_DIR to override)"
  exit 1
fi

echo "Memory repo status ($MEMORY_DIR):"
git -C "$MEMORY_DIR" status -sb

if [ "${1:-}" != "--commit" ] && [ "${COMMIT_MEMORY:-0}" != "1" ]; then
  cat <<'MSG'

Dry run. Before committing, make sure you have:
  1. updated project CONTEXT.md files
  2. updated project memory files
  3. committed and pushed touched project repos

Then run:  save.sh --commit
MSG
  exit 0
fi

git -C "$MEMORY_DIR" add -A

if git -C "$MEMORY_DIR" diff --cached --quiet; then
  echo "No memory changes to commit."
else
  git -C "$MEMORY_DIR" commit -m "save: update agent memory"
fi

git -C "$MEMORY_DIR" push
git -C "$MEMORY_DIR" status -sb
