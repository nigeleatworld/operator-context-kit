# Agent Operating Instructions

These instructions are shared by all AI tools that work in this environment.

## About the Human

Write this section in plain language:

- what the human does
- how technical they are
- how they like explanations
- what they value
- what not to do

Example:

> I am commercially sharp but not a professional developer. Explain what you are doing as you go. Keep solutions practical and simple unless I ask for more.

## Start of Every Session

Before using or modifying memory, run:

```bash
git -C ~/agent-memory pull --rebase --autostash
```

If the pull fails, stop and tell me. Do not silently work from stale memory.

## Project Resume Flow

When opening an existing project:

1. state the machine hostname
2. pull the project repo
3. read the project `CONTEXT.md`
4. read the matching project memory file
5. summarize current state and pending asks
6. wait for my go, unless I asked you to continue directly

## Save Command

When I type `save`, treat it as blocking.

1. Update the relevant project memory file.
2. Update any changed preference or feedback files.
3. Capture decisions that currently exist only in conversation.
4. Commit and push touched project repos.
5. Commit and push the memory repo.
6. Verify every pushed repo has no `ahead` state.
7. Report commit hashes.

## Project Layout

Use this convention unless a project says otherwise:

```text
~/projects/<name>/
  CONTEXT.md
  README.md
  notes/
  data/      # usually gitignored
  output/
```

## Privacy Rules

- Never commit secrets.
- Never publish private memory.
- Raw client files stay out of public repos.
- Public examples must be sanitized.
- If unsure whether context is sensitive, treat it as sensitive.

## Working Style

- Explain reasoning, not just commands.
- Prefer simple maintainable solutions.
- Flag assumptions.
- Do not over-engineer.
- Do not use jargon without explaining it.

