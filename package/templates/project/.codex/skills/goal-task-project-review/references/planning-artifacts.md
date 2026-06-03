# 計画資料とプロジェクト資料

## 主要資料

`README.md`

- リポジトリの入口。
- 初回利用手順、プロジェクトの識別情報、重要な入口が変わったときに更新する。

`docs/project_index.md`

- プロジェクト資料の正本索引。
- 資料を追加、移動、アーカイブ、正本化したときに更新する。

`docs/goals/goal_index.md`

- approved、active、completed、blocked、canceled の Goal 正本。
- 未承認候補はここに載せない。

`docs/goals/goal_candidates.md`

- 未承認 Goal 候補の正本。
- 候補表だけでなく、候補ごとの詳細節を追加する。

`docs/tasks/task_board.md`

- active、planned、completed、blocked、deferred の Task 正本。

`docs/tasks/issue_backlog.md`

- 横断的な未解決課題、既知制約、ブロッカーの正本。

`docs/decisions/decision_log.md`

- Goal 横断の判断履歴。
- セッションを越えて残すべき判断に使う。

`docs/inventory/artifact_index.md`

- 重要成果物とその所在。
- 正本出力、レポート、図表、データセット、生成ファイルがプロジェクト記録の一部になったときに更新する。

`docs/inventory/docs_inventory.md`

- 資料の状態、所有者、鮮度。
- 資料を追加、アーカイブ、移動、陳腐化扱いにしたときに更新する。

## 任意資料

`docs/plans/`

- 1つの Task や Cycle より広い長期計画。
- 関連する Goal や Task へリンクする。

`docs/planning/`

- プロジェクトが作成している場合だけ使う、高レベル計画領域。
- ロードマップ、要件、ソース資産整理、アーキテクチャ前提に使う。

`docs/runbooks/`

- 繰り返し使う運用手順。
- 将来の Agent や運用者が実行すべきコマンドや手順を置く。

`docs/reports/`

- 最終報告、調査まとめ、納品メモ。

## 配置ルール

- 実行状態は Goal / Task 資料へ更新する。
- スコープ、ロードマップ、要件、前提は計画資料へ更新する。
- 正本成果物の集合や所在が変わった場合は inventory を更新する。
- セッションを越えて残す判断は decision log を更新する。
- 生ログは原則として残さず、必要な結果を要約する。
