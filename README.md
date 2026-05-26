# Goal + Task Driven Project Template

Goal 駆動 + Task 駆動でプロジェクトを運用するためのテンプレートパッケージです。

このテンプレートは、ユーザー承認済みの Goal を正本化し、Goal ごとに Cycle と Task を分け、AIエージェントが作業・検証・記録を進めやすい資料構成を提供します。

## 目的

- Goal、Cycle、Task の関係を明確にする
- ユーザー承認が必要な判断点を資料として残す
- AIエージェントが自動化できる範囲と停止すべき範囲を分ける
- 完了条件、検証結果、未解決課題を正本資料へ戻す
- 新規プロジェクトへ同じ運用ルールを展開しやすくする

## 使い方

テンプレートパッケージへ移動します。

```cmd
cd goal-task-project-template-package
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
├── general-goal-task-driven-project-method-report.md
├── general-approval-and-ai-agent-automation-sequence.md
└── goal-task-project-template-package/
    ├── README.md
    ├── deploy.cmd
    ├── scripts/
    ├── templates/
    └── 説明資料/
```

## 主な資料

- [Goal 駆動 + Task 駆動プロジェクト運用 調査・設計レポート](general-goal-task-driven-project-method-report.md)
- [Goal + Task 運用におけるユーザー承認タイミングと AIエージェントによる自動化範囲](general-approval-and-ai-agent-automation-sequence.md)
- [テンプレートパッケージ README](goal-task-project-template-package/README.md)
- [Goal 駆動 + Task 駆動プロジェクト運用説明](goal-task-project-template-package/説明資料/Goal駆動Task駆動プロジェクト運用説明.md)
- [ユーザー承認タイミングと AIエージェントによる自動化範囲](goal-task-project-template-package/説明資料/ユーザー承認タイミングとAIエージェントによる自動化範囲.md)

## 展開される運用ルール

展開後のプロジェクトには、主に次の資料が作成されます。

- `AGENTS.md`: AIエージェント向けの運用ルール
- `docs/project_index.md`: プロジェクト資料の入口
- `docs/goals/goal_index.md`: ユーザー承認済み Goal の正本
- `docs/goals/goal_candidates.md`: 未承認 Goal 候補の置き場
- `docs/tasks/task_board.md`: Task の状態管理
- `docs/tasks/issue_backlog.md`: 横断的な課題とブロッカー
- `docs/decisions/decision_log.md`: 重要な決定履歴
- `docs/inventory/`: 成果物と資料の棚卸し

## ライセンス

未定です。
