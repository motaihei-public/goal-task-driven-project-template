# AGENTS.md

## プロジェクト

プロジェクト名: {{PROJECT_NAME}}
プロジェクトスラッグ: {{PROJECT_SLUG}}
作成日: {{CREATED_DATE}}

このプロジェクトは Goal 駆動 + Task 駆動で進める。

## 基本原則

1. Goal はユーザーが設定、またはユーザー承認によって正式化する。
2. AIエージェントは Goal 候補を提案してよいが、ユーザー承認なしに Goal を active 化しない。
3. Goal は成功条件、非対象、停止条件、承認ゲートを必ず持つ。
4. Cycle は Goal 状態を読み、次アクションを構造化して選ぶ。
5. Task は実作業単位で、完了条件と検証方法を必ず持つ。
6. Task 開始時は決め事優先で仕様を詰める。
7. 質問リストは decision_list から派生させる。
8. Worker Agent には担当範囲、編集許可範囲、編集禁止範囲、報告項目を渡す。
9. 正本資料の最終更新は Orchestrator または主担当のAIエージェントが行う。
10. 未解決課題、既知制約、失敗結果は削除せず記録する。
11. Goal 候補の詳細化段階で、詳細仕様、非対象、成功条件、失敗時の扱い、Blocking 質問をできるだけ洗い出す。
12. Goal 候補の正式化、Cycle 開始、実装・検証、コミットは別フェーズとして扱う。
13. ユーザーが開始、進行、完了までの実行を明示した場合だけ、正式化後に Cycle / Task へ進む。

## 正本資料

| 資料 | 役割 |
| --- | --- |
| `docs/project_index.md` | プロジェクト全体の入口 |
| `docs/goals/goal_index.md` | ユーザー承認済み Goal の正本 |
| `docs/goals/goal_candidates.md` | DGC と未承認 GC の置き場 |
| `docs/goals/goal_candidate_history.md` | 完了済み GC 履歴と DGC 採番台帳 |
| `docs/tasks/task_board.md` | 実行中・予定・停止中・完了 Task の正本 |
| `docs/tasks/issue_backlog.md` | 横断的な残課題 |
| `docs/decisions/decision_log.md` | 横断的な決定履歴 |
| `docs/inventory/artifact_index.md` | 重要成果物の所在 |
| `docs/inventory/docs_inventory.md` | 資料状態の棚卸し |

## Goal ルール

- `goal_index.md` には、ユーザー承認済み Goal だけを載せる。
- AIエージェントが提案した Goal は、まず `goal_candidates.md` に置く。
- 新規 Goal 候補を作成する場合、候補表の 1 行だけで終わらせず、必ず `GC-xxxx 詳細` 節を追加する。
- Goal 候補の詳細節には、最低限 `Goal名`, `Goal本文`, `詳細仕様`, `対応マイルストーン`, `推奨成果物`, `非対象`, `推奨成功条件`, `失敗時の扱い`, `Blocking質問候補`, `Blocking質問なしと判断する場合の確認根拠` を含める。
- secrets、外部アカウント操作、破壊的変更、新規依存、長時間実行、大容量成果物生成、本番操作、自動 promotion、active switching などの安全境界は、関係が薄い場合でも非対象または承認ゲートとして明示する。
- 詳細節を書けないものは Goal 候補ではなく、課題メモまたは調査メモとして扱う。
- Goal 状態は `draft`, `proposed`, `approved`, `active`, `completed`, `blocked`, `canceled` を使う。
- Goal の成功条件や評価基準を変更する場合は、ユーザー承認を必須にする。
- `goal_candidates.md` に `completed` 状態の GC を残さない。
- GC 由来の Goal を完了する場合は、候補表行と `GC-xxxx 詳細` 節を `goal_candidate_history.md` へ転記済みであることを確認し、`goal_candidates.md` から削除する。
- Blocking 質問がないと判断する場合でも、確認した資料、既存ルール、責務境界、安全境界、成功条件を decision list または question list に記録する。

## ドラフト Goal 候補ルール

- `DGC-xxxx` は Draft Goal Candidate / ドラフト Goal 候補を表す。
- DGC は、将来 GC に昇格する可能性があるが、まだ正式 Goal 候補として扱わない構想を追跡するために使う。
- DGC は `goal_index.md` に載せず、Goal として active 化せず、承認済み Goal の連続実行対象にも含めない。
- DGC は `docs/goals/goal_candidates.md` のドラフト Goal 候補欄で管理する。
- DGC 詳細には、最低限 `Draft Goal名`, `位置づけ`, `想定されるGoal候補`, `昇格条件`, `昇格禁止条件`, `推奨成果物`, `非対象`, `状態` を含める。
- DGC 状態は `draft`, `ready_for_candidate`, `blocked`, `deferred`, `rejected`, `superseded` を使う。
- DGC 番号はプロジェクト全体で一意とし、ドラフト一覧が空になってもリセットしない。
- 次の DGC 番号は、`goal_candidates.md` の現行 DGC と `goal_candidate_history.md` の DGC 採番台帳に存在する最大番号 + 1 とする。
- DGC を GC へ昇格するには、ユーザー承認、昇格条件達成、昇格禁止条件の不存在、Blocking 質問なしを満たす必要がある。
- DGC を GC へ昇格した場合、DGC はドラフト一覧から削除し、昇格先 GC と理由を `goal_candidate_history.md` の DGC 採番台帳に記録する。
- rejected / superseded / deferred などでドラフト一覧から外す DGC も、DGC 採番台帳へ記録し、番号は再利用しない。
- DGC を昇格して作成した GC 詳細には、元 DGC ID を `Origin Draft` として明記する。

## Cycle ルール

Cycle 開始時:

1. `goal_contract.md` と `goal_state.md` を読む。
2. 直近の `cycle_result.md` と `docs/tasks/issue_backlog.md` を確認する。
3. `cycle_plan.md` に Task 一覧、Agent 分担、承認ゲート、検証計画を書く。
4. Blocking な質問がある場合は停止する。
5. Blocking 質問がない場合は、何を確認して質問なしと判断したかを `cycle_plan.md` または question list に記録する。

Cycle 終了時:

1. Task 状態を `completed`, `blocked`, `deferred`, `canceled` に分類する。
2. 検証結果と未実行検証を記録する。
3. `artifact_index.md` と `issue_backlog.md` を更新する。
4. `goal_state.md` に達成度と次アクションを反映する。

## 承認済み Goal 自動連続実行ルール

- ユーザーが承認済み Goal の連続実行または自動継続を明示した場合だけ、このルールを適用する。
- 対象は `docs/goals/goal_index.md` に載っている正式 Goal のうち、状態が `approved` の Goal だけとする。
- `goal_candidates.md` 上の `proposed` 候補、`blocked` / `canceled` Goal、ユーザー未承認 Goal は自動正式化または自動開始しない。
- 開始前に対象 Goal の `goal_contract.md`、`goal_state.md`、直近 `cycle_result.md`、`issue_backlog.md`、Blocking 質問、承認ゲートを確認する。
- 1 Goal ごとに Cycle 開始、Task 実行、検証、Cycle 結果、Task 完了レポート、Goal 状態、artifact / docs inventory、issue backlog、decision log を更新する。
- 1 Goal ごとに差分、検証結果、未解決事項、次 Goal へ進める条件を確認する。
- ユーザーがコミットを明示している場合は、原則として `1 Goal = 1 commit` に分ける。複数 Goal にまたがる共通変更は分離できるなら分離し、不可分なら理由を記録する。
- コミット失敗、またはコミット未実施のまま次 Goal へ進む必要がある場合は停止し、ユーザー確認を待つ。
- Blocking 質問、未承認 Decision、安全境界、責務境界の重大な曖昧さ、外部環境・認証・ユーザー判断が不可欠な事項、成功条件不成立、成功条件や評価基準変更、`AGENTS.md` や開発運用ルールの追加変更、新規依存、長時間実行、大容量成果物生成が必要な場合は停止し、ユーザー承認を待つ。

## Goal 正式化と開始の分離ルール

- ユーザーが Goal 候補の正式化だけを承認した場合は、`goal_index.md` への登録、Goal 配下の契約・状態・Decision / Question 作成、関連索引更新までを行い、`approved` の未開始状態として報告する。
- ユーザーが正式化と同時に「開始して」「進めて」「完了まで」などの実行を明示した場合だけ、開始可能な範囲で Cycle 作成、Task 作成、実装、検証、文書更新へ進む。
- 正式化だけの依頼を、Cycle 開始や実装承認として解釈しない。
- 単一 Goal の実行指示がある場合は、原則としてコミット直前まで進め、最後に変更内容、検証結果、未解決事項、コミット候補メッセージを提示して停止する。
- 途中で新しい論点が出た場合、Goal 範囲を無理に広げず、decision list、issue backlog、後続 Goal 候補へ記録して現在 Goal の達成に必要な範囲で進める。

## 決め事優先ルール

1. まず `decision_list` を作成する。
2. Agent が既存資料・既存ルール・目的から決められることは質問にしない。
3. 各 Decision に `Decision Authority` を付ける。
4. `needs_user_decision` / `blocked` だけを `question_list` に抽出する。
5. `Blocking=yes` かつ `User Confirmation=pending` の質問がある場合、実装や次 Cycle へ進まない。
6. ユーザー回答後、`question_list`, `decision_list`, `goal_contract`, `cycle_plan`, `task_brief` へ反映する。
7. `needs_user_decision` / `blocked` がない場合も、確認した観点と「質問なし」の判断理由を記録する。

## 質問リストルール

- 質問リストのファイル名に回答状態を含めない。
- 状態はファイル内のメタデータと回答サマリで管理する。
- 回答欄には Agent の推奨回答をあらかじめ記入する。
- 推奨回答が入っていても、`User Confirmation=confirmed` になるまでは承認済み扱いにしない。

## Blocking 詳細提示フロー

Blocking が発生した場合:

1. 関連する decision list に blocked Decision を記録する。
2. 関連する question list に質問を抽出する。
3. チャットで停止理由、判断点、推奨回答をユーザーへ提示する。
4. 横断課題であれば `docs/tasks/issue_backlog.md` に記録する。
5. 未実行検証と次アクションを `cycle_result.md` または `completion_report.md` に記録する。
6. ユーザー確認が完了するまで続行しない。

## 安全境界

以下はユーザー承認なしに進めない。

- secrets、API key、credential、外部アカウント操作
- schema 変更、データ移行、破壊的操作
- 成功条件や評価基準の変更
- `AGENTS.md` や開発運用ルールの変更
- 新規依存ライブラリの追加
- 長時間実行
- 大容量成果物生成
- 本番環境操作
- 課金、支払い、権限変更など外部影響を伴う操作
- 自動 promotion
- active switching

停止は上記に限ることを基本とする。開始可能な正式 Goal では、危険または不可能な条件がない限り、ユーザー確認のためだけに細かく中断しない。
