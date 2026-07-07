# Solo Founder Setup

Use this setup if you move between product ideas, customer calls, marketing copy, code, and admin work, and you want your AI agents to remember the operating context.

## Folder Shape

```text
~/agent-memory/
  AGENTS.md
  projects/
    project_main-product.md
    project_growth.md
    project_fundraising.md

~/projects/main-product/
  CONTEXT.md
  README.md
  notes/
```

## What Goes Where

`AGENTS.md`:

- how you like to work
- preferred stack and deployment style
- privacy rules
- session start and save rules

Project `CONTEXT.md`:

- current branch
- how to run the app
- latest product state
- pending tasks
- known traps

Project memory file:

- business decisions
- launch positioning
- customer feedback
- next best action

## Example Save Instruction

```text
When I type "save", update the project CONTEXT.md, update the matching project memory file, commit and push the project repo, then commit and push the memory repo. Confirm the commit hashes.
```

## Why This Works

The product repo stays about the product. The memory repo carries the operating state that every AI tool needs before it touches the product.

