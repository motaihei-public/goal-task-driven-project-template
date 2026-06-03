# Goal 正式化と実行フロー

## 目的

Goal 駆動 + Task 駆動のワークフローを再現可能に実行するための参照資料です。典型的なトリガーは「次の作業を開始して」です。

## 正本資料

| ファイル | 役割 |
| --- | --- |
| `docs/goals/goal_index.md` | 承認済み、進行中、完了済み Goal の正本 |
| `docs/goals/goal_candidates.md` | DGC とユーザー承認前の GC |
| `docs/goals/goal_candidate_history.md` | 完了済み GC 履歴と DGC 採番台帳 |
| `docs/tasks/task_board.md` | 進行中、予定、停止中、完了済み Task の正本 |
| `docs/tasks/issue_backlog.md` | 横断的な未解決課題と既知制約 |
| `docs/decisions/decision_log.md` | Goal 横断の判断履歴 |
| `docs/inventory/artifact_index.md` | 成果物 ID と所在 |
| `docs/inventory/docs_inventory.md` | 資料棚卸し状態 |

## フェーズ 1: 次の候補を決める

1. `goal_index.md` を読み、active / approved / completed の Goal を確認する。
2. `goal_candidates.md` を読み、DGC と GC を分けて一覧化する。
3. 直近完了 Goal の `goal_state.md` と `cycle_result.md` があれば読み、`次アクション` を推薦順の参考にする。
4. 順序が不明な場合は `docs/plans/` 配下の計画資料を確認する。
5. 次の観点で候補を推薦する。
   - 依存関係として自然か
   - 安全境界に収まるか
   - 必要な入力が揃っているか
   - ブロッカーや延期理由があるか
6. ユーザー承認がまだない場合は、次をできるだけ詰めて推薦を提示し、DGC 昇格または GC 正式化の承認待ちで停止する。
   - 詳細仕様
   - 非対象
   - 成功条件
   - 失敗時の扱い
   - Blocking 質問候補
   - Blocking 質問なしと判断する場合の確認根拠

## フェーズ 2: DGC を GC へ昇格する

DGC の GC 昇格をユーザーが承認した場合だけ、`goal_candidates.md` に GC 行と `GC-xxxx 詳細` 節を作成します。

元 DGC はドラフト一覧から削除し、`goal_candidate_history.md` の DGC 採番台帳へ昇格先 GC と理由を記録します。

このフェーズでは Goal 正式化、active 化、実装、コミットは行いません。

## フェーズ 3: 承認済み GC を正式化する

次の未使用番号で `docs/goals/GOAL-xxxx/` を作成します。必須ファイルは次の通りです。

- `goal_contract.md`
- `goal_state.md`
- `goal_decision_list_01.md`
- `goal_question_list_01.md`
- 必要に応じて `docs/runbooks/goal-xxxx_start_prompt.md`

`goal_contract.md` には最低限、次を含めます。

- メタデータ: Goal ID、元候補、名称、状態、日付、所有者
- Goal 本文
- 成功条件と測定方法
- 非対象
- 停止条件
- 承認ゲート
- 予算や上限
- decision list / question list への参照

decision list には最低限、次を含めます。

- 正式採用判断。状態は `needs_user_decision` とし、承認済みとして記録する。
- 実装スコープ
- 入力境界
- 出力境界
- 安全境界
- 下流影響の境界

question list には、ユーザー承認を `User Confirmation=confirmed` として記録します。
Blocking 質問がない場合でも、確認した資料、既存ルール、責務境界、安全境界、成功条件を question list に記録します。

更新対象:

- `goal_index.md`: approved Goal として追加する。
- `goal_candidates.md`: GC を正式化済みとして整理する。
- `decision_log.md`: 正式化判断を追加する。
- `artifact_index.md`: 新しい Goal 資料を追加する。
- `docs_inventory.md`: 新しい Goal 資料を追加する。
- `issue_backlog.md`: 新規課題がないこと、または発見した課題を記録する。

正式化だけの依頼では、ここで `approved` の未開始状態として停止します。

## フェーズ 4: 実装 Cycle を開始する

ユーザーが「開始して」「進めて」「完了まで」などを明示した場合だけ、実装 Cycle を開始します。

正式化だけの依頼を Cycle 開始や実装承認として扱いません。

1. Goal contract / state の状態を `approved` から `active` にする。
2. `docs/goals/GOAL-xxxx/cycle_01/cycle_plan.md` を作成する。
3. `docs/tasks/active/T-IMPL-xxx/` に active Task 資料を作成する。
   - `task_brief.md`
   - `task_decision_list_01.md`
   - `task_question_list_01.md`
4. `docs/tasks/task_board.md` の進行中 Task 表を更新する。
5. Task decision list から `needs_user_decision` または `blocked` だけを question list に抽出する。
6. Blocking 質問がなければ、何を確認して質問なしと判断したかを記録して実装へ進む。

## フェーズ 5: 実装する

既存のプロジェクトパターンを優先します。

- 新規依存より、標準ライブラリと既存依存を優先する。
- 新しい抽象化より、既存ヘルパーを優先する。
- 正本成果物には決定的な ID やパスを使う。
- 広い検証より、まず変更範囲に対応した検証を行う。

明示承認なしに触らないもの:

- `AGENTS.md`
- secrets や API key
- DB schema / migration
- Dockerfile / base image
- 本番環境や外部アカウント
- 破壊的操作

途中停止する条件:

- 破壊的操作が必要
- 責務境界の重大な曖昧さがある
- 外部環境、認証、ユーザー判断が不可欠
- 成功条件が成立しない
- 成功条件や評価基準の変更が必要

新しい論点が出た場合は、現在 Goal の範囲を無理に広げず、decision list、issue backlog、後続 Goal 候補へ記録します。

## フェーズ 6: 検証する

リポジトリで定義されている標準検証コマンドを使います。まだ標準がない場合は、変更ファイルに対応する最小限の検証を選び、その選択理由を Task または Cycle 資料に記録します。

例:

```powershell
pytest
npm test
dotnet test
```

検証が失敗した場合は修正して再実行します。解消できない場合は Goal を完了扱いにせず、失敗内容を cycle / task 資料と issue backlog に記録します。

## フェーズ 7: Cycle を閉じる

成功条件を満たしたら、次を行います。

1. `docs/goals/GOAL-xxxx/cycle_01/cycle_result.md` を作成する。
2. `docs/tasks/completed/T-IMPL-xxx/` に次のファイルを作成または移動する。
   - `task_brief.md`
   - `task_decision_list_01.md`
   - `task_question_list_01.md`
   - `completion_report.md`
3. `docs/tasks/active/T-IMPL-xxx/` を削除する。
4. Goal contract / state を `completed` にする。
5. `task_board.md` で Task を進行中から完了済みに移す。
6. 次を更新する。
   - `goal_index.md`
   - `goal_candidates.md`
   - `goal_candidate_history.md`
   - `decision_log.md`
   - `artifact_index.md`
   - `docs_inventory.md`
   - `issue_backlog.md`
7. 他に明確な次アクションがなければ、`次アクション` を `propose_next_goal` として記録する。

GC 由来 Goal を completed にする場合は、GC 履歴への転記と `goal_candidates.md` からの削除を確認します。

## フェーズ 8: コミット直前で確認する

単一 Goal の場合は、原則としてコミット直前まで自動実行し、次を提示して停止します。

- 変更内容
- 検証結果
- 未解決事項
- コミット候補メッセージ

複数 Goal を連続実行する場合は、1 Goal ごとに差分、検証結果、未解決事項、次 Goal へ進める条件を確認します。

## フェーズ 9: 依頼があればコミットする

ユーザーがコミットを依頼した場合:

1. `commit-with-plan` スキルを使う。
2. `git status --short` を確認する。
3. 無関係な未コミットファイルを除外する。
4. 関連する検証を実行する。
5. 意図したファイルだけをステージングする。
6. 原則 `1 Goal = 1 commit` として、日本語の Conventional Commits メッセージでコミットする。

複数 Goal にまたがる共通変更がある場合は、分離できるなら分離します。不可分なら、コミット計画または最終報告に理由を記録します。

ユーザーが明示しない限り、自動でコミットしないでください。
