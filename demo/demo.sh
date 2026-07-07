#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_DIR="${DEMO_DIR:-/tmp/operator-context-kit-demo}"
MEMORY_DIR="$DEMO_DIR/agent-memory"
PROJECT_DIR="$DEMO_DIR/launch-planner"

say() {
  printf "\n\033[1m%s\033[0m\n" "$1"
}

run() {
  printf "\033[2m$ %s\033[0m\n" "$*"
  "$@"
}

rm -rf "$DEMO_DIR"
mkdir -p "$DEMO_DIR"

say "1. Bootstrap a private agent-memory repo"
run bash "$ROOT_DIR/scripts/bootstrap.sh" "$MEMORY_DIR"

say "2. Create a normal project repo with a CONTEXT.md"
mkdir -p "$PROJECT_DIR/notes"
cp "$MEMORY_DIR/templates/CONTEXT.md" "$PROJECT_DIR/CONTEXT.md"
cat > "$PROJECT_DIR/README.md" <<'TXT'
# Launch Planner

A tiny example project used to show Operator Context Kit.
TXT
git -C "$PROJECT_DIR" init -b main
git -C "$PROJECT_DIR" add -A
git -C "$PROJECT_DIR" commit -m "Initial launch planner project"

say "3. Simulate the end-of-session save"
cat > "$PROJECT_DIR/CONTEXT.md" <<'TXT'
# Project Context

This file is the handoff packet for the project.

## What This Is

Launch Planner is a tiny example app for planning a product launch.

## Current Status

- State: local prototype
- Branch: main
- Local path: /tmp/operator-context-kit-demo/launch-planner
- Deployment: none
- Last verified: demo run

## Decisions Made

- Keep the first version local-only.
- Use Markdown for launch notes before adding any app code.

## Pending Work

1. Draft the launch checklist.
2. Add one example launch note.
3. Decide whether this should become a real app.

## Things Not To Break

- Keep the demo free of real private data.
TXT

cat > "$MEMORY_DIR/projects/project_launch-planner.md" <<'TXT'
---
type: project
name: launch-planner
---

# Launch Planner Memory

## Snapshot

Tiny demo project used to show how a future AI session can resume from files.

## Latest State

- Project repo has a filled-in CONTEXT.md.
- Next best action is to draft the launch checklist.

## Save Log

- Demo: project context updated and committed.
TXT

git -C "$PROJECT_DIR" add -A
git -C "$PROJECT_DIR" commit -m "Update project context"
git -C "$MEMORY_DIR" add -A
git -C "$MEMORY_DIR" commit -m "save: update launch-planner context"

say "4. Simulate a cold resume in another tool"
printf "A new agent can now read:\n"
printf "  - %s\n" "$MEMORY_DIR/AGENTS.md"
printf "  - %s\n" "$MEMORY_DIR/projects/project_launch-planner.md"
printf "  - %s\n" "$PROJECT_DIR/CONTEXT.md"
printf "\nIt can brief the project without seeing the previous chat:\n\n"
sed -n '/## Pending Work/,$p' "$PROJECT_DIR/CONTEXT.md"

say "Demo complete"
printf "Scratch files are in %s\n" "$DEMO_DIR"

