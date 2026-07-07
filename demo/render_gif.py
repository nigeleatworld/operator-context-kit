#!/usr/bin/env python3
"""Render a lightweight terminal demo GIF for the README."""

from __future__ import annotations

from pathlib import Path
from textwrap import wrap

from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parent
OUT = ROOT / "operator-context-kit.gif"

WIDTH = 1120
HEIGHT = 690
PADDING = 30
TITLE_H = 42
LINE_H = 24
BG = "#101418"
PANEL = "#151b22"
TEXT = "#d8dee9"
MUTED = "#8b949e"
GREEN = "#7ee787"
BLUE = "#79c0ff"
YELLOW = "#f2cc60"
RED = "#ff7b72"


def load_font(size: int) -> ImageFont.FreeTypeFont:
    for candidate in (
        "/System/Library/Fonts/Menlo.ttc",
        "/System/Library/Fonts/Monaco.ttf",
        "/System/Library/Fonts/Courier.ttc",
    ):
        path = Path(candidate)
        if path.exists():
            return ImageFont.truetype(str(path), size=size)
    return ImageFont.load_default()


FONT = load_font(20)
BOLD = load_font(22)
SMALL = load_font(17)


SCENES = [
    (
        "1. Bootstrap private memory",
        [
            ("$ git clone https://github.com/YOURNAME/operator-context-kit.git", BLUE),
            ("$ cd operator-context-kit", BLUE),
            ("$ bash scripts/bootstrap.sh ~/agent-memory", BLUE),
            ("Initialized empty Git repository in ~/agent-memory/.git/", MUTED),
            ("Created agent memory repo at ~/agent-memory", GREEN),
            ("Next: edit AGENTS.md and connect a private remote", TEXT),
        ],
    ),
    (
        "2. Give every agent the same instructions",
        [
            ("$ ln -s ~/agent-memory/AGENTS.md ~/.codex/AGENTS.md", BLUE),
            ("$ ln -s ~/agent-memory/AGENTS.md ~/.claude/CLAUDE.md", BLUE),
            ("", TEXT),
            ("One AGENTS.md now tells every tool:", TEXT),
            ("- pull memory at session start", TEXT),
            ("- read project CONTEXT.md before acting", TEXT),
            ("- treat save as a blocking command", TEXT),
        ],
    ),
    (
        "3. Save project state to files",
        [
            ("> save", YELLOW),
            ("Updating project CONTEXT.md...", TEXT),
            ("Updating project memory file...", TEXT),
            ("$ git -C ~/projects/launch-planner commit -m 'Update context'", BLUE),
            ("$ git -C ~/agent-memory commit -m 'save: update launch-planner'", BLUE),
            ("Project commit: 8fd3bdd", GREEN),
            ("Memory commit: 26166b5", GREEN),
        ],
    ),
    (
        "4. Resume cold in another tool",
        [
            ("> resume work on launch-planner", YELLOW),
            ("Pulling private memory repo...", TEXT),
            ("Reading AGENTS.md and CONTEXT.md...", TEXT),
            ("Current state: local prototype, no deployment", GREEN),
            ("Pending work:", TEXT),
            ("1. Draft the launch checklist", TEXT),
            ("2. Add one example launch note", TEXT),
            ("3. Decide whether this should become a real app", TEXT),
        ],
    ),
    (
        "The rule",
        [
            ("An agent is not done until the next agent", GREEN),
            ("can pick up from files.", GREEN),
            ("", TEXT),
            ("No database. No server. No MCP.", RED),
            ("Markdown + Git + discipline.", BLUE),
        ],
    ),
]


def draw_frame(title: str, lines: list[tuple[str, str]]) -> Image.Image:
    img = Image.new("RGB", (WIDTH, HEIGHT), BG)
    draw = ImageDraw.Draw(img)

    draw.rounded_rectangle(
        [18, 18, WIDTH - 18, HEIGHT - 18],
        radius=16,
        fill=PANEL,
        outline="#30363d",
        width=2,
    )
    draw.ellipse([42, 38, 56, 52], fill=RED)
    draw.ellipse([64, 38, 78, 52], fill=YELLOW)
    draw.ellipse([86, 38, 100, 52], fill=GREEN)
    draw.text((PADDING + 100, 34), "operator-context-kit demo", fill=MUTED, font=SMALL)

    y = PADDING + TITLE_H + 16
    draw.text((PADDING + 10, y), title, fill=TEXT, font=BOLD)
    y += 42

    for raw, color in lines:
        wrapped = wrap(raw, width=82) or [""]
        for idx, line in enumerate(wrapped):
            prefix = "  " if idx else ""
            draw.text((PADDING + 10, y), prefix + line, fill=color, font=FONT)
            y += LINE_H
        y += 4

    draw.text(
        (PADDING + 10, HEIGHT - 52),
        "github.com/nigeleatworld/operator-context-kit",
        fill=MUTED,
        font=SMALL,
    )
    return img


def main() -> None:
    frames: list[Image.Image] = []
    durations: list[int] = []
    for title, lines in SCENES:
        frame = draw_frame(title, lines)
        frames.extend([frame] * 2)
        durations.extend([900, 900])

    frames[0].save(
        OUT,
        save_all=True,
        append_images=frames[1:],
        duration=durations,
        loop=0,
        optimize=True,
    )
    print(f"Wrote {OUT}")


if __name__ == "__main__":
    main()

