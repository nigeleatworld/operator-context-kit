# Consultant Setup

Use this setup if you work across clients and need strong separation between reusable methods, client deliverables, and private operating memory.

## Folder Shape

```text
~/agent-memory/
  AGENTS.md
  projects/
    project_client-alpha.md
    project_reusable-toolkit.md
  references/
    delivery-rules.md
    design-rules.md

~/work/client-alpha/
  CONTEXT.md
  data/       # raw client files, usually gitignored
  notes/
  output/

~/projects/reusable-toolkit/
  CONTEXT.md
  README.md
  src/
```

## Separation Rules

- Client raw data stays in the client work repo or local folder.
- Reusable tools go in a separate public or private toolkit repo.
- Memory stores decisions and workflow state, not sensitive source data.
- Public examples must be sanitized before being copied out.

## Example Project Context Prompt

```text
Read CONTEXT.md and the matching memory file before touching this client repo. Treat data/ as raw input. Do not modify source files. Put final deliverables in output/. Keep reusable code in the toolkit repo, not in the client folder.
```

## Why This Works

The AI agent can help across client work without blending client-specific material into reusable public tools.

