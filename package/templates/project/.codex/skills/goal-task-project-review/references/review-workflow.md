# レビュー手順リファレンス

## 確認順序

現在のプロジェクトでは、次の順で確認します。

1. `git status --short --branch`
2. `README.md`
3. `AGENTS.md`
4. `docs/project_index.md`
5. `docs/goals/goal_index.md`
6. `docs/goals/goal_candidates.md`
7. `docs/goals/goal_candidate_history.md`
8. `docs/tasks/task_board.md`
9. `docs/tasks/active/`, `docs/tasks/blocked/`, `docs/tasks/completed/`, `docs/tasks/deferred/`
10. `docs/tasks/issue_backlog.md`
11. `docs/decisions/decision_log.md`
12. `docs/inventory/artifact_index.md`
13. `docs/inventory/docs_inventory.md`
14. `docs/planning/` が存在する場合だけ確認する。

外部リポジトリや外部ソースフォルダーは、ユーザーが明示的に編集を依頼しない限り読み取り専用で確認します。

## 現状確認の問い

ファイルを更新する前に、次を確認します。

- active、approved、completed、blocked、canceled の Goal は何か。
- DGC、未承認 GC、approved 未開始 Goal、active Goal、completed Goal が混ざっていないか。
- 完了済み GC が `goal_candidates.md` に残っていないか。
- 一覧から外した DGC が `goal_candidate_history.md` の採番台帳に残っているか。
- active、planned、blocked、completed、deferred の Task は何か。
- `task_board.md` と `docs/tasks/active`, `blocked`, `completed`, `deferred` の配置は一致しているか。
- 次アクションに影響する open Issue は何か。
- accepted、pending、blocked の Decision は何か。
- 依頼された変更の正本配置はどこか。
- 依頼内容が安全境界を越えるか。

## 更新先の目安

既定では次の配置を使います。

- プロジェクト入口: `README.md`, `docs/project_index.md`
- Goal 実行: `docs/goals/`
- DGC / GC 管理: `docs/goals/goal_candidates.md`, `docs/goals/goal_candidate_history.md`
- Task 実行: `docs/tasks/task_board.md`, `docs/tasks/active/`, `docs/tasks/blocked/`, `docs/tasks/completed/`, `docs/tasks/deferred/`
- 横断判断: `docs/decisions/decision_log.md`
- 成果物所在や生成物: `docs/inventory/artifact_index.md`
- 資料状態と所有者: `docs/inventory/docs_inventory.md`
- 長期計画: `docs/plans/`
- 任意の高レベル計画: `docs/planning/`
- 手順書: `docs/runbooks/`
- 最終報告や調査まとめ: `docs/reports/`

## 計画と実行記録の境界

計画資料は、次の問いに答えます。

- 何を作る、または何を変えるのか。
- なぜ順序やスコープを変えるのか。
- どのソース資産、制約、リスクが重要か。
- セッションを越えて残すべき前提は何か。

Goal / Task 資料は、次の問いに答えます。

- どの承認済み Goal を実行しているのか。
- どの成功条件と停止条件が適用されるのか。
- どの Task が active なのか。
- どの検証を実行したのか。
- Cycle で何を完了、延期、ブロックしたのか。

両者はリンクしてよいですが、高レベル計画資料へ詳細な実行ログを重複記録しないでください。

## 安全境界

次の操作は、ユーザー承認前に停止します。

- `AGENTS.md` や運用ルールの編集
- 成功条件や評価基準の変更
- 依存関係の追加
- schema、migration、secrets、credential の変更
- 本番操作や外部アカウント操作
- 破壊的操作
- 長時間実行ジョブ
- 大容量成果物生成

ブロックされた場合は、関連する decision / question list に記録し、横断課題であれば `docs/tasks/issue_backlog.md` にも記録します。
