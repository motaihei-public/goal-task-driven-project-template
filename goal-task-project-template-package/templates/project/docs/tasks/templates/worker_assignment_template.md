# Worker 作業割当

## メタデータ

| 項目 | 値 |
| --- | --- |
| Task ID | TASK-xxxx |
| Worker |  |
| 割当日 | {{CREATED_DATE}} |

## 担当範囲


## 編集許可範囲

-

## 編集禁止範囲

- `AGENTS.md`
- `docs/goals/*/goal_state.md`
- `docs/tasks/issue_backlog.md`
- secrets と `.env`
- 明示的に割り当てられていない migration
- 未承認の本番操作または外部アカウント操作

## 必須報告項目

Worker は以下を必ず報告する。

1. 変更ファイル
2. 実装概要
3. 実行した検証
4. 未実行の検証
5. 行った判断
6. 発見した未解決課題
7. Orchestrator 向け統合メモ