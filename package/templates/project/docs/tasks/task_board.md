# Task ボード

このファイルは、Task 状態の正本です。

Task の詳細資料は状態別ディレクトリに置きます。

- 実行中: `docs/tasks/active/T-xxxx/`
- 停止中: `docs/tasks/blocked/T-xxxx/`
- 完了済み: `docs/tasks/completed/T-xxxx/`
- 延期: `docs/tasks/deferred/T-xxxx/`
- アーカイブ: `docs/tasks/archive/`

## 進行中 Task

| Task ID | Task 名 | Goal | Cycle | 種別 | Flow 種別 | 状態 | 優先度 | Task ディレクトリ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

## 予定 Task

| Task ID | Task 名 | Goal | 種別 | Flow 種別 | 優先度 | 参照元 |
| --- | --- | --- | --- | --- | --- | --- |

## 完了済み Task

| Task ID | Task 名 | Goal | 完了判定 | 完了日 | レポート |
| --- | --- | --- | --- | --- | --- |

## 停止中 Task

| Task ID | Task 名 | ブロッカー | 解除条件 | Task ディレクトリ |
| --- | --- | --- | --- | --- |

## 延期 Task

| Task ID | Task 名 | 理由 | 再確認条件 | Task ディレクトリ |
| --- | --- | --- | --- | --- |

## ルール

- Task ID は再利用しない。
- Task 開始時は `active/T-xxxx/` に `task_brief.md`, `task_decision_list_01.md`, `task_question_list_01.md` を作成する。
- Task 完了時は `completion_report.md` を作成し、Task 資料を `completed/T-xxxx/` へ移す。
- Blocking が解消しない Task は `blocked/T-xxxx/` へ移し、解除条件をこのボードへ記録する。
- 延期した Task は `deferred/T-xxxx/` へ移し、再確認条件をこのボードへ記録する。
- 状態別ディレクトリへ移した場合は、このボードのリンクも同時に更新する。
