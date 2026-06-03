# Goal + Task Driven Project Template

Goal 駆動 + Task 駆動でプロジェクトを運用するためのテンプレートパッケージです。

このテンプレートは、実プロジェクトで使った運用の考え方を一般化し、内容を薄めて紹介・再利用しやすくしたものです。

ユーザー承認済みの Goal を正本化し、Goal ごとに Cycle と Task を分け、AIエージェントが作業・検証・記録を進めやすい資料構成を提供します。

プロジェクト固有の文脈やドメイン知識までは含めないため、展開後は各プロジェクトの正本資料に合わせて調整する前提です。

## 主な用語

| 用語 | 意味 |
| --- | --- |
| DGC | Draft Goal Candidate。正式なGoal候補にする前のドラフト候補。 |
| GC | Goal Candidate。ユーザー承認前の正式Goal候補。 |
| Goal | ユーザー承認済みの目的単位。成功条件、非対象、停止条件を持つ。 |
| Cycle | 1つのGoalを進めるための短い実行単位。計画と結果を残す。 |
| Task | Cycle内の具体的な作業単位。状態別ディレクトリで管理する。 |
| Blocking | ユーザー判断や外部条件が必要で、AIエージェントが自動で進めない状態。 |
| 正本資料 | プロジェクト状態、判断、成果物の基準になるMarkdown資料群。 |

## 目的

- Goal、Cycle、Task の関係を明確にする
- DGC、GC、GOAL の段階を分ける
- ユーザー承認が必要な判断点を資料として残す
- AIエージェントが自動化できる範囲と停止すべき範囲を分ける
- 完了条件、検証結果、未解決課題を正本資料へ戻す
- 新規プロジェクトへ同じ運用ルールを展開しやすくする

## 使い方

テンプレートパッケージへ移動します。

```cmd
cd package
```

対話形式で展開する場合:

```cmd
deploy.cmd
```

展開先とプロジェクト名を指定する場合:

```cmd
deploy.cmd C:\workspace\repos MyProject01
```

作成されたプロジェクトは Git リポジトリとして初期化され、可能であれば初回コミットも作成されます。

## 構成

```text
.
├── 01_Goal駆動Task駆動プロジェクト運用説明.md
├── 02_ユーザー承認タイミングとAIエージェントによる自動化範囲.md
├── 03_ゴール・タスク駆動資料管理シーケンス解説.md
├── 04_ゴール・タスク駆動資料管理.pptx
├── assets/
│   └── doc-images/
└── package/
    ├── README.md
    ├── deploy.cmd
    ├── scripts/
    └── templates/
```

## 主な資料

- [01 Goal 駆動 + Task 駆動プロジェクト運用説明](01_Goal駆動Task駆動プロジェクト運用説明.md)
- [02 ユーザー承認タイミングと AIエージェントによる自動化範囲](02_ユーザー承認タイミングとAIエージェントによる自動化範囲.md)
- [03 ゴール・タスク駆動資料管理シーケンス解説](03_ゴール・タスク駆動資料管理シーケンス解説.md)
- [04 ゴール・タスク駆動資料管理スライド](04_ゴール・タスク駆動資料管理.pptx)
- [テンプレートパッケージ README](package/README.md)

`assets/doc-images/` は、解説Markdownから参照する画像置き場です。`deck/` や `archive/` を管理対象外にしても、Markdownの画像プレビューが切れないように管理対象として残します。

## 展開される運用ルール

展開後のプロジェクトには、主に次の資料が作成されます。

- `AGENTS.md`: AIエージェント向けの運用ルール
- `docs/project_index.md`: プロジェクト資料の入口
- `docs/goals/goal_index.md`: ユーザー承認済み Goal の正本
- `docs/goals/goal_candidates.md`: DGC と未承認 GC の置き場
- `docs/goals/goal_candidate_history.md`: 完了済み GC 履歴と DGC 採番台帳
- `docs/tasks/task_board.md`: Task の状態管理
- `docs/tasks/active/`, `blocked/`, `completed/`, `deferred/`: Task 状態別ディレクトリ
- `docs/tasks/issue_backlog.md`: 横断的な課題とブロッカー
- `docs/decisions/decision_log.md`: 重要な決定履歴
- `docs/inventory/`: 成果物と資料の棚卸し

## ライセンス

未定です。
