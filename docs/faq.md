# FAQ

## Why not just a CLAUDE.md?

A `CLAUDE.md` solves one tool on one machine. The kit adds the other three dimensions: multiple tools reading the same instructions, multiple machines syncing through Git, and a save discipline so state actually lands in files. If you only ever use one tool on one machine, a single instruction file may be all you need.

## Why not an MCP memory server or a vector database?

Those optimize for automatic capture and semantic search. This kit optimizes for the opposite: a small, curated, human-readable set of files you can read, diff, and prune. You always know exactly what your agents believe, and you can fix it with a text editor. Automatic memory accumulates noise you cannot easily audit; curated memory stays small enough to load entirely into context.

The two are not exclusive. You can run an MCP memory server on top of this and still keep the Markdown files as the source of truth.

## Do I need to be a developer?

No. You need to be comfortable with basic Git: clone, commit, push, pull. Your agents run most of those commands for you; the kit's instruction templates tell them to.

## Won't the agent forget to save?

Sometimes, yes. That is why `save` is a ritual you type, not something you hope happens. The shared `AGENTS.md` makes it a blocking command with a checklist, so one word from you triggers the whole sequence. Tools with hook support (Claude Code, for example) can also run the memory pull automatically at session start.

## What goes in the memory repo vs the project repo?

Project repos hold the work: code, docs, deliverables, and a `CONTEXT.md` describing the current state of that project. The memory repo holds what crosses projects: who you are, how you like to work, privacy rules, and one small memory file per project for decisions and state that do not belong in the project repo itself. Rule of thumb: if a stranger cloning the project would need it, it goes in `CONTEXT.md`; if only your agents need it, it goes in memory.

## Is a private GitHub repo safe enough for my memory?

For most people, yes: it is the same trust level as private code. If that does not fit your threat model, use a self-hosted Git remote, or keep the memory repo local-only and sync it another way. Either way: no secrets in memory, ever. API keys and credentials live in environment files and keychains, not Markdown.

## Does this work for a team?

It is designed solo-first. The `CONTEXT.md` pattern transfers directly to teams (it is just good handoff documentation), and each person keeps their own private memory repo. A shared team memory repo raises questions about ownership and privacy this kit does not try to answer.

## Why "operator"?

Someone who runs AI agents as part of real work: a founder, a consultant, an analyst, a builder. The name marks the audience; this is a kit for the person operating the agents, not for the people building agent frameworks.

## My tools already support AGENTS.md natively. Do I still need the symlinks?

Adoption is spreading; where a tool reads `AGENTS.md` directly, skip the symlink. The symlinks exist for tools that still read their own file name (`CLAUDE.md`, `GEMINI.md`). The point is one file, however each tool finds it.
