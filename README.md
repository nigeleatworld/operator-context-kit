# Operator Context Kit

> **Archived: this is a snapshot from July 2026, not a maintained project.**
>
> I built this by packaging the memory system I actually use to run Claude Code
> and Codex across two Macs. It works, and everything below is real. But I kept
> using the live system after publishing this, and it has since moved past what
> is written here, in ways that matter:
>
> - **Concurrent sessions clobber each other.** Two agents in one working tree
>   means whichever saves first commits the other's half-finished work. I hit
>   this repeatedly. The mitigation is a pre-commit guard that refuses a commit
>   whose tests fail, plus either separate git worktrees or the discipline of
>   running one agent at a time. Nothing here warns you about it.
> - **Treat the remote as the source of truth and the machine as a cache.** The
>   two-machine example below is right about syncing, but the useful invariant
>   is narrower: nothing should exist in only one place. What matters is an
>   audit that flags anything with no remote, not cloning everything everywhere.
> - **Have a second model review the first.** Routing work to a different model
>   for adversarial review, including on images, changed more outcomes for me
>   than any part of this kit.
> - **Never let an agent report work it did not do.** "Committed and pushed" has
>   to mean a tool call ran, or cross-machine handoff quietly breaks.
>
> Read this as a working starting point and a record of what I thought in July
> 2026, not as current advice. Take the ideas, expect to outgrow them.

A Git-based memory and handoff system for people who run AI agents every day.

Keep Claude Code, Codex, Cursor, Gemini, and similar tools aligned across projects, sessions, and machines, using nothing but plain Markdown and Git.

**No database. No server. No MCP. No framework. Files.**

![Operator Context Kit demo](demo/operator-context-kit.gif)

## The Problem

AI agents are strong in the moment and weak at continuity. If you use them seriously, you know the moment:

- you re-explain project state for the third time this week
- Claude did something Codex cannot see
- you switch machines and the thread is gone
- a task is "done" in chat but recorded nowhere durable
- private context, client work, and public examples are quietly blending together

Chat history does not fix this. It does not sync across tools, it does not survive machine changes, and no agent reads it before starting work.

## The Fix

Five pieces, all plain Markdown and Git:

| Piece | What it is |
|---|---|
| A private `agent-memory` repo | One Git repo holding everything your agents should remember about you and your work |
| A shared `AGENTS.md` | One instruction file every tool reads, so they all follow the same rules |
| A `CONTEXT.md` per project | The handoff packet inside each project repo: state, decisions, pending work, traps |
| The `save` ritual | A blocking command: work is not done until context is updated, committed, and pushed |
| Privacy rules | Real memory stays private; anything published is sanitized first |

The core rule: **an agent is not done until the next agent can pick up from files.**

```mermaid
flowchart TD
  S[Start session] --> PULL[Pull private memory repo]
  PULL --> READ[Read AGENTS.md and project CONTEXT.md]
  READ --> WORK[Do project work]
  WORK --> SAVE[Save ritual]
  SAVE --> PCOMMIT[Commit and push project repo]
  SAVE --> MCOMMIT[Commit and push memory repo]
  PCOMMIT --> NEXT[Any tool, any machine, next session resumes]
  MCOMMIT --> NEXT
```

## Quick Start

Five minutes, three steps.

**1. Bootstrap your private memory repo:**

```bash
git clone https://github.com/YOURNAME/operator-context-kit.git
cd operator-context-kit
bash scripts/bootstrap.sh ~/agent-memory
```

**2. Edit `~/agent-memory/AGENTS.md`** with your actual preferences, workflow rules, and privacy boundaries. The template prompts you for each section.

**3. Point your tools at it.** Each tool reads a persistent instruction file; symlink them to the shared one (back up any existing file first):

| Tool | Instruction file |
|---|---|
| Codex | `ln -s ~/agent-memory/AGENTS.md ~/.codex/AGENTS.md` |
| Claude Code | `ln -s ~/agent-memory/AGENTS.md ~/.claude/CLAUDE.md` |
| Cursor | reads `AGENTS.md` in the project root |
| Gemini CLI | `ln -s ~/agent-memory/AGENTS.md ~/.gemini/GEMINI.md` |

Then give your memory repo a **private** remote (GitHub private repo, or any Git host you trust) so it syncs across machines.

New to this? Follow the [first-week walkthrough](docs/walkthrough.md).

Want to see the loop first? Run the local [demo](demo/README.md):

```bash
bash demo/demo.sh
```

## Daily Workflow

At the start of a session (your `AGENTS.md` tells the agent to do this itself):

```bash
git -C ~/agent-memory pull --rebase --autostash
```

At the end of meaningful work, type `save` to your agent. Per the shared instructions, it will:

1. update the project `CONTEXT.md` and matching memory file
2. commit and push touched project repos
3. commit and push the memory repo
4. verify nothing is left ahead of origin, and report commit hashes

`scripts/save.sh` is a manual fallback for the memory-repo half when you want to run it yourself.

That is the whole trick. Continuity comes from the discipline, not from tooling.

## Example Setups

- [Solo founder](examples/solo-founder/README.md): product, growth, fundraising, and admin work.
- [Consultant](examples/consultant/README.md): client separation, reusable tooling, and deliverable hygiene.
- [Two machines](examples/two-machine-setup/README.md): laptop plus desktop, or local machine plus server.

## Who This Is For

- Solo founders and operators using AI coding agents daily
- Consultants switching between client work, product work, and personal systems
- Anyone comfortable with basic Git who wants agents to be useful without building an internal platform
- People juggling two or more AI tools that cannot see each other's conversations

## What This Is Not

- Not a vector memory database
- Not an MCP server
- Not a replacement for project documentation
- Not a place to publish your private memory
- Not magic context sync across closed AI products

If you want automatic memory with search layers and daemons, other projects do that. This kit bets the other way: curated, human-readable files beat automatic capture, because you can read, diff, and prune exactly what your agents believe. More in the [FAQ](docs/faq.md).

## Design Principles

- Markdown first. If humans cannot read it, it will rot.
- Git is the source of truth. Conversation history is not durable.
- Memory is private by default.
- Export only curated context to less-trusted agents.
- Every active project gets a `CONTEXT.md`.
- Save decisions, pending work, and known traps, not transcripts.
- Prefer boring shell scripts over a service you need to maintain.

## Where This Comes From

This kit is the sanitized pattern extracted from a real setup running daily since early 2026: two machines, three AI tools, one private memory repo. The pattern is public; the memory is not. That separation is the point.

## Privacy

Your real memory repo should be private. Before publishing anything derived from your setup, run the [privacy checklist](docs/privacy-checklist.md); it includes checking Git history, not just the working tree.

## Roadmap

- v0.1 (now): templates, three example setups, bootstrap and save scripts, privacy checklist
- v0.2: installer that wires instruction files for Claude Code, Codex, Cursor, and Gemini
- v0.3: secret scanner and public/private export guard
- v0.4: stale-context check (flag `CONTEXT.md` files older than their repo's last commit)

## License

MIT
