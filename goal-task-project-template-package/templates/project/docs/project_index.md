# プロジェクト索引

プロジェクト名: {{PROJECT_NAME}}
作成日: {{CREATED_DATE}}

## 正本入口

| 用途 | 参照先 |
| --- | --- |
| プロジェクトルール | [../AGENTS.md](../AGENTS.md) |
| Goal 一覧 | [goals/goal_index.md](goals/goal_index.md) |
| Goal 候補 | [goals/goal_candidates.md](goals/goal_candidates.md) |
| 完了済み Goal 候補履歴 | [goals/goal_candidate_history.md](goals/goal_candidate_history.md) |
| Task ボード | [tasks/task_board.md](tasks/task_board.md) |
| 残課題 | [tasks/issue_backlog.md](tasks/issue_backlog.md) |
| 決定ログ | [decisions/decision_log.md](decisions/decision_log.md) |
| 成果物索引 | [inventory/artifact_index.md](inventory/artifact_index.md) |
| 資料棚卸し | [inventory/docs_inventory.md](inventory/docs_inventory.md) |

## 運用

- Goal はユーザー承認済みのみ `goal_index.md` に載せる。
- AIエージェントが提案したの未承認 Goal は `goal_candidates.md` に置く。
- 完了済み候補から正式 Goal への対応履歴は `goal_candidate_history.md` に記録する。
- Task 開始時は実装前に decision list を作成する。
- Blocking 質問がある場合は停止する。
- 未解決課題、既知制約、失敗結果は削除せず記録する。

## 最新更新

| 日付 | 更新 |
| --- | --- |
| {{CREATED_DATE}} | Goal + Task テンプレートパッケージからプロジェクト雛形を作成。 |
