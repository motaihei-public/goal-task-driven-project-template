# プロジェクト索引

プロジェクト名: {{PROJECT_NAME}}
作成日: {{CREATED_DATE}}

## 正本入口

| 用途 | 参照先 |
| --- | --- |
| プロジェクトルール | [../AGENTS.md](../AGENTS.md) |
| Goal 一覧 | [goals/goal_index.md](goals/goal_index.md) |
| Goal 候補 | [goals/goal_candidates.md](goals/goal_candidates.md) |
| Goal 候補履歴 / DGC 採番台帳 | [goals/goal_candidate_history.md](goals/goal_candidate_history.md) |
| Task ボード | [tasks/task_board.md](tasks/task_board.md) |
| 残課題 | [tasks/issue_backlog.md](tasks/issue_backlog.md) |
| 決定ログ | [decisions/decision_log.md](decisions/decision_log.md) |
| 成果物索引 | [inventory/artifact_index.md](inventory/artifact_index.md) |
| 資料棚卸し | [inventory/docs_inventory.md](inventory/docs_inventory.md) |

## 同梱 Codex スキル

| スキル | 用途 |
| --- | --- |
| `.codex/skills/start-next-goal` | 次の DGC / GC 確認、正式化、Cycle / Task 開始、完了処理 |
| `.codex/skills/refine-goal-candidate` | DGC / GC の正式化前詳細化、Blocking 質問洗い出し、承認判断材料の整理 |
| `.codex/skills/project-status-goals` | Goal / Task / Issue / 候補の状況確認 |
| `.codex/skills/goal-task-project-review` | 資料棚卸し、計画・判断ログ・索引更新 |
| `.codex/skills/commit-with-plan` | 意味単位のコミット計画、検証、ステージング、コミット |

## 運用

- Goal はユーザー承認済みのみ `goal_index.md` に載せる。
- AIエージェントが提案した未承認 Goal 候補は `goal_candidates.md` の GC 欄に置く。
- 正式 Goal 候補にする前の構想は `DGC-xxxx` として `goal_candidates.md` のドラフト欄に置く。
- DGC は `goal_index.md` に載せず、active 化せず、承認済み Goal の連続実行対象にも含めない。
- 完了済み GC から正式 Goal への対応履歴と、一覧から外した DGC の採番履歴は `goal_candidate_history.md` に記録する。
- Task 詳細資料は `docs/tasks/active`, `blocked`, `completed`, `deferred` の状態別ディレクトリで管理する。
- Task 開始時は実装前に decision list を作成する。
- Blocking 質問がある場合は停止する。
- 未解決課題、既知制約、失敗結果は削除せず記録する。

## 最新更新

| 日付 | 更新 |
| --- | --- |
| {{CREATED_DATE}} | Goal + Task テンプレートパッケージからプロジェクト雛形を作成。 |
