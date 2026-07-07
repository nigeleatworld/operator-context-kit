# First-Week Walkthrough

A concrete path from zero to the full loop. Budget: 15 minutes of setup, then it runs itself.

## Day 0: Bootstrap (10 minutes)

Create your private memory repo:

```bash
git clone https://github.com/YOURNAME/operator-context-kit.git
cd operator-context-kit
bash scripts/bootstrap.sh ~/agent-memory
```

Create a **private** repo on GitHub (or your Git host) named `agent-memory`, then connect it:

```bash
git -C ~/agent-memory remote add origin git@github.com:YOURNAME/agent-memory.git
git -C ~/agent-memory push -u origin main
```

Open `~/agent-memory/AGENTS.md` and fill it in. Be blunt and specific; this file is read at the start of every session by every tool. The two sections that matter most:

- **About the Human**: what you do, how technical you are, how you want things explained.
- **Privacy Rules**: what must never leave your machine or appear in public output.

Symlink it into your tools (back up existing files first):

```bash
ln -s ~/agent-memory/AGENTS.md ~/.codex/AGENTS.md
ln -s ~/agent-memory/AGENTS.md ~/.claude/CLAUDE.md
```

## Day 1: First real session

Pick one active project. Copy the context template into it:

```bash
cp ~/agent-memory/templates/CONTEXT.md ~/projects/my-project/CONTEXT.md
```

Start your agent in that project and say:

> Read CONTEXT.md. It is mostly empty. Fill it in from what you can see in this repo, then ask me for anything you cannot infer.

Ten minutes of answering questions gives you a handoff packet that every future session starts from.

Work normally. At the end, type:

> save

Watch what the agent does: it should update `CONTEXT.md`, update the project's memory file, commit and push both repos, and report commit hashes. If it skips a step, correct it once; the instruction lives in `AGENTS.md`, so the correction sticks.

## Day 2: The payoff test

Open a **different** AI tool (or the same tool after clearing the conversation) and say:

> Resume work on my-project.

If your `AGENTS.md` and `CONTEXT.md` are doing their jobs, the agent pulls memory, reads the context, and briefs you on where things stand without you explaining anything. Whatever it gets wrong tells you exactly what to add to the files.

## Day 3+: Second machine (if you have one)

```bash
git clone git@github.com:YOURNAME/agent-memory.git ~/agent-memory
ln -s ~/agent-memory/AGENTS.md ~/.codex/AGENTS.md
ln -s ~/agent-memory/AGENTS.md ~/.claude/CLAUDE.md
```

Pull your project repo, start a session, say "resume work on my-project". Continuity across machines is now just Git.

## What good looks like after a week

- You have stopped re-explaining project state.
- Any tool can pick up any project cold.
- `save` is muscle memory at the end of real work.
- Your memory repo has a handful of small, current files, not a transcript archive.

## Common mistakes

- **Writing memory like a diary.** Save decisions, state, and traps. Delete what is stale; small files stay trustworthy.
- **Skipping the pull at session start.** That is how one machine overwrites another's updates. Put the pull command in `AGENTS.md` so agents do it themselves.
- **Putting secrets in memory.** Keys and credentials go in environment files and keychains, never in Markdown that syncs to a remote.
- **Waiting to be reminded to save.** If the session produced decisions, type `save` before you close it.
