#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-$HOME/agent-memory}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ -e "$TARGET" ]; then
  echo "Target already exists: $TARGET"
  exit 1
fi

mkdir -p "$TARGET/projects" "$TARGET/templates"
cp "$ROOT_DIR/templates/AGENTS.md" "$TARGET/AGENTS.md"
cp "$ROOT_DIR/templates/project-memory.md" "$TARGET/projects/project_example.md"
cp "$ROOT_DIR/templates/CONTEXT.md" "$TARGET/templates/CONTEXT.md"
cp "$ROOT_DIR/templates/project-memory.md" "$TARGET/templates/project-memory.md"
cp "$ROOT_DIR/scripts/save.sh" "$TARGET/save.sh"
chmod +x "$TARGET/save.sh"

git -C "$TARGET" init -b main
git -C "$TARGET" add -A
git -C "$TARGET" commit -m "Initial agent memory scaffold"

cat <<MSG

Created agent memory repo at $TARGET

Next steps:
  1. Edit $TARGET/AGENTS.md with your real preferences and privacy rules.
  2. Create a PRIVATE remote and connect it:
       git -C $TARGET remote add origin git@github.com:YOURNAME/agent-memory.git
       git -C $TARGET push -u origin main
  3. Symlink AGENTS.md into your tools (back up existing files first):
       ln -s $TARGET/AGENTS.md ~/.codex/AGENTS.md
       ln -s $TARGET/AGENTS.md ~/.claude/CLAUDE.md
MSG
