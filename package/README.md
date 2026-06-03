# Goal + Task プロジェクトテンプレートパッケージ

このパッケージは、Goal 駆動 + Task 駆動の運用ルールを持つ新規プロジェクトを作成します。

作成されるプロジェクトには、進行管理用の Codex スキルも同梱されます。

このパッケージは、実プロジェクトで使った運用の考え方を一般化した紹介用テンプレートです。

プロジェクト固有の文脈やドメイン知識は含めないため、展開先プロジェクトに合わせた調整を前提にしています。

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

- `start-next-goal`: DGC / GC の確認、正式化、Cycle / Task 開始、完了処理を支援
- `refine-goal-candidate`: DGC / GC の正式化前詳細化、Blocking 質問洗い出し、承認判断材料の整理を支援
- `project-status-goals`: Goal / Task / Issue / 候補の状況確認を支援
- `goal-task-project-review`: 資料棚卸し、計画・判断ログ・索引更新を支援
- `commit-with-plan`: 意味単位のコミット計画、検証、ステージング、コミットを支援

## 使い方

ダブルクリックで実行:

```text
deploy.cmd
```

スクリプトは次の値を入力として求めます。

- 展開先フォルダパス
- プロジェクト名

コマンドラインから実行する場合:

```cmd
deploy.cmd C:\workspace\repos MyProject01
```

## 入力ルール

- プロジェクト名は半角英数字のみ使用できます。
- プロジェクトルートフォルダは、プロジェクト名を小文字のケバブケースに変換して作成します。
- 例: `MyProject01` は `my-project01` になります。
- 作成したプロジェクトは Git リポジトリとして初期化され、可能であれば初回コミットも作成されます。
- `.codex/skills/` に進行管理用スキルが展開されます。

## 展開される主な運用要素

- `DGC-xxxx`: 正式 Goal 候補にする前のドラフト候補
- `GC-xxxx`: ユーザー承認前の正式 Goal 候補
- `GOAL-xxxx`: ユーザー承認済み Goal
- `docs/tasks/active/`: 実行中 Task 資料
- `docs/tasks/blocked/`: 停止中 Task 資料
- `docs/tasks/completed/`: 完了済み Task 資料
- `docs/tasks/deferred/`: 延期 Task 資料
- `docs/goals/goal_candidate_history.md`: 完了済み GC 履歴と DGC 採番台帳

## 説明資料

- [01 Goal 駆動 + Task 駆動プロジェクト運用説明](../01_Goal駆動Task駆動プロジェクト運用説明.md)
- [02 ユーザー承認タイミングと AIエージェントによる自動化範囲](../02_ユーザー承認タイミングとAIエージェントによる自動化範囲.md)
- [03 ゴール・タスク駆動資料管理シーケンス解説](../03_ゴール・タスク駆動資料管理シーケンス解説.md)
- [04 ゴール・タスク駆動資料管理スライド](../04_ゴール・タスク駆動資料管理.pptx)
