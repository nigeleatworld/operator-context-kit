# Repo Diagram

```mermaid
flowchart TD
  H[Human operator] --> A[AI agent]
  A --> S[Start session]
  S --> PULL[Pull private memory repo]
  PULL --> READ[Read AGENTS.md and project CONTEXT.md]
  READ --> WORK[Do project work]
  WORK --> SAVE[Save ritual]
  SAVE --> PCOMMIT[Commit and push project repo]
  SAVE --> MCOMMIT[Commit and push memory repo]
  PCOMMIT --> NEXT[Next session can resume]
  MCOMMIT --> NEXT

  subgraph Private Memory Repo
    AGENTS[AGENTS.md]
    PM[project memory files]
  end

  subgraph Project Repo
    CTX[CONTEXT.md]
    CODE[code and docs]
  end

  PULL --> AGENTS
  PULL --> PM
  READ --> CTX
  WORK --> CODE
```

