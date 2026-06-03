# {{PROJECT_NAME}}

作成日: {{CREATED_DATE}}

このプロジェクトは Goal 駆動 + Task 駆動の運用方式で進めます。

この雛形は、プロジェクトの文脈を自動で完全理解するものではありません。

Goal / Task / Decision / Inventory の型を置き、プロジェクト固有の判断を正本資料へ残しやすくするための初期フレームです。

最初に読む資料:

- [AGENTS.md](AGENTS.md)
- [docs/project_index.md](docs/project_index.md)

主な用語:

| 用語 | 意味 |
| --- | --- |
| DGC | Draft Goal Candidate。正式なGoal候補にする前のドラフト候補。 |
| GC | Goal Candidate。ユーザー承認前の正式Goal候補。 |
| Goal | ユーザー承認済みの目的単位。成功条件、非対象、停止条件を持つ。 |
| Cycle | 1つのGoalを進めるための短い実行単位。計画と結果を残す。 |
| Task | Cycle内の具体的な作業単位。状態別ディレクトリで管理する。 |
| Blocking | ユーザー判断や外部条件が必要で、AIエージェントが自動で進めない状態。 |
| 正本資料 | プロジェクト状態、判断、成果物の基準になるMarkdown資料群。 |

同梱 Codex スキル:

- `.codex/skills/start-next-goal`
- `.codex/skills/refine-goal-candidate`
- `.codex/skills/project-status-goals`
- `.codex/skills/goal-task-project-review`
- `.codex/skills/commit-with-plan`

主な管理単位:

- `DGC-xxxx`: 正式 Goal 候補にする前のドラフト候補
- `GC-xxxx`: ユーザー承認前の正式 Goal 候補
- `GOAL-xxxx`: ユーザー承認済み Goal
- `docs/tasks/active/`, `blocked/`, `completed/`, `deferred/`: Task 状態別ディレクトリ
