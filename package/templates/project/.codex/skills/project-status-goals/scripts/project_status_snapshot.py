#!/usr/bin/env python3
"""Print a compact JSON snapshot from canonical Goal/Task Markdown docs."""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def table_rows(markdown: str, heading: str) -> list[list[str]]:
    pattern = re.compile(rf"^## {re.escape(heading)}\s*$", re.MULTILINE)
    match = pattern.search(markdown)
    if not match:
        return []
    tail = markdown[match.end() :]
    next_heading = re.search(r"^##\s+", tail, re.MULTILINE)
    section = tail[: next_heading.start()] if next_heading else tail
    rows: list[list[str]] = []
    for line in section.splitlines():
        stripped = line.strip()
        if not stripped.startswith("|") or "---" in stripped:
            continue
        cells = [cell.strip() for cell in stripped.strip("|").split("|")]
        if cells and not all(cell == "" for cell in cells):
            rows.append(cells)
    return rows[1:] if rows else []


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default=".", help="Repository root")
    args = parser.parse_args()
    root = Path(args.root).resolve()

    goal_index = read(root / "docs/goals/goal_index.md")
    goal_candidates = read(root / "docs/goals/goal_candidates.md")
    task_board = read(root / "docs/tasks/task_board.md")
    issue_backlog = read(root / "docs/tasks/issue_backlog.md")

    snapshot = {
        "active_goals": table_rows(goal_index, "進行中 Goal"),
        "approved_goals": table_rows(goal_index, "承認済み Goal"),
        "active_tasks": table_rows(task_board, "進行中 Task"),
        "goal_candidates": table_rows(goal_candidates, "正式 Goal 候補"),
        "draft_goal_candidates": table_rows(goal_candidates, "ドラフト Goal 候補"),
        "open_issues": [
            row for row in table_rows(issue_backlog, "未解決課題") if len(row) > 2 and row[2] == "open"
        ],
    }
    print(json.dumps(snapshot, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
