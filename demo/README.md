# Demo

The demo shows the full loop without requiring your real memory repo or a GitHub remote.

```bash
bash demo/demo.sh
```

It creates scratch repos under `/tmp/operator-context-kit-demo`:

- `agent-memory/`
- `launch-planner/`

The script demonstrates:

1. bootstrapping a private memory repo
2. adding a project `CONTEXT.md`
3. committing project context and memory
4. simulating a cold resume from files

## Recording A GIF

This repo includes a generated terminal-style GIF:

```bash
python3 demo/render_gif.py
```

That writes `demo/operator-context-kit.gif`.

To record a real terminal session instead, one simple option is:

```bash
asciinema rec /tmp/operator-context-kit.cast -c "bash demo/demo.sh"
agg /tmp/operator-context-kit.cast demo/operator-context-kit.gif
```

If you do not use `asciinema` and `agg`, record the same command with your preferred terminal recorder.
