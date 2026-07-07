# Two-Machine Setup

Use this setup if you switch between a laptop and desktop, or between a local machine and a server.

## Mental Model

```mermaid
flowchart LR
  A[Laptop] -->|pull at session start| M[(Private memory repo)]
  D[Desktop] -->|pull at session start| M
  A -->|push on save| M
  D -->|push on save| M
  A -->|push project commits| G[(Project repos)]
  D -->|pull project commits| G
```

## Rules

1. Pull memory at the start of every session.
2. Pull the active project repo before working.
3. Save by pushing both the project repo and the memory repo.
4. Never assume another machine has conversation history.

## Start Command

```bash
git -C ~/agent-memory pull --rebase --autostash
git -C ~/projects/my-project pull --rebase --autostash
```

## Save Command

```bash
git -C ~/projects/my-project add -A
git -C ~/projects/my-project commit -m "Describe project change"
git -C ~/projects/my-project push

git -C ~/agent-memory add -A
git -C ~/agent-memory commit -m "save: update my-project context"
git -C ~/agent-memory push
```

## Why This Works

The machine does not matter. The next AI session reads the same project files and the same memory files before it acts.

