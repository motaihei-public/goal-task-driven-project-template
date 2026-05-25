# Goal 駆動 + Task 駆動プロジェクト運用 調査・設計レポート

目的:

- Goal 駆動 + Task 駆動の進め方を別プロジェクトへ移植する
- スクリプトで展開できる `AGENTS.md` と管理ファイルのテンプレートを含んだパッケージ設計の参考にする

## 要約

この運用方式は、ユーザー承認済みの Goal を正本化し、Goal の中で Cycle を切り、Cycle 内の Task を decision-first で実行し、結果を正本資料へ戻す方式である。

別プロジェクトへ移植する場合は、`AGENTS.md` と `docs/` 配下の正本資料、Goal / Task テンプレート群を最小パッケージにするのがよい。

## AGENTS.md の配置

推奨配置:

```text
<project-root>/AGENTS.md
```

基本的にはプロジェクトルートに 1 つ置く。

サブディレクトリごとに異なる運用ルールが必要な場合だけ、追加の `AGENTS.md` を置く。ただし、最初のテンプレートパッケージではルート 1 つに寄せる方が運用が単純になる。

## AGENTS.md の役割

`AGENTS.md` は、プロジェクトの運用憲法に近い位置づけ。

主な内容:

- Goal はユーザー設定またはユーザー承認で正式化する。
- AIエージェントは Goal 候補を提案できるが、未承認のまま active 化しない。
- Goal には成功条件、非対象、停止条件、承認ゲートを必須にする。
- Cycle は Goal 状態を読み、次アクションを構造化して選ぶ。
- Task は実作業単位で、完了条件と検証方法を必ず持つ。
- Task 開始時はまず decision list を作り、質問はそこから派生させる。
- Blocking 質問がある場合、実装や次 Cycle へ進まない。
- 未解決課題、既知制約、失敗結果は削除せず記録する。
- secrets、外部アカウント操作、破壊的変更、新規依存、長時間実行などはユーザー承認ゲートにする。

## Goal 駆動 + Task 駆動の基本フロー

### 1. Goal 候補を作る

未承認の提案は以下に置く。

```text
docs/goals/goal_candidates.md
```

Goal 候補は表の 1 行だけで終わらせず、必ず `GC-xxxx 詳細` 節を作る。

### 2. ユーザー承認で正式 Goal 化する

承認済み Goal だけを以下に載せる。

```text
docs/goals/goal_index.md
```

Goal 状態値:

- `draft`
- `proposed`
- `approved`
- `active`
- `completed`
- `blocked`
- `canceled`

### 3. Goal ごとに契約と状態を持つ

各 Goal は以下のようなディレクトリを持つ。

```text
docs/goals/GOAL-xxxx/
```

主なファイル:

- `goal_contract.md`
- `goal_state.md`
- `goal_decision_list_01.md`
- `goal_question_list_01.md`
- `cycle_01/cycle_plan.md`
- `cycle_01/cycle_result.md`

### 4. Cycle を開始する

Cycle 開始時に読む資料:

- `goal_contract.md`
- `goal_state.md`
- 直近の `cycle_result.md`
- `docs/tasks/issue_backlog.md`

Cycle 開始時に作る資料:

- `cycle_plan.md`

`cycle_plan.md` には以下を書く。

- Task 一覧
- Agent 分担
- 編集許可範囲
- 編集禁止範囲
- 承認ゲート
- 検証計画

### 5. Task を実行する

Task は実作業単位。

Task ごとに主に以下を持つ。

- `task_brief.md`
- `task_decision_list_01.md`
- `task_question_list_01.md`
- `completion_report.md`

実装前に `decision_list` を作り、`needs_user_decision` / `blocked` だけを質問リストへ抽出する。

### 6. Cycle を閉じる

Cycle 終了時には `cycle_result.md` に以下を書く。

- 完了済み Task
- 検証結果
- 実施した Decision
- 未解決課題
- 成果物
- 次アクション
- 次 Goal 継続可否

あわせて以下の正本資料を更新する。

- `goal_state.md`
- `task_board.md`
- `artifact_index.md`
- `docs_inventory.md`
- `issue_backlog.md`
- `decision_log.md`

## 正本資料一覧

`AGENTS.md` で明示するとよい中核ファイル。

| 資料 | 役割 |
| --- | --- |
| `docs/project_index.md` | プロジェクト全体の入口。どの正本資料を見るかの索引 |
| `docs/goals/goal_index.md` | ユーザー承認済み Goal の正本 |
| `docs/goals/goal_candidates.md` | AIエージェントが提案した未完了・未承認 Goal 候補 |
| `docs/tasks/task_board.md` | 進行中、予定、完了、停止中 Task の正本 |
| `docs/tasks/issue_backlog.md` | 横断的な残課題、制約、ブロッカー |
| `docs/decisions/decision_log.md` | Goal / Task をまたぐ決定履歴 |
| `docs/inventory/artifact_index.md` | 成果物の所在、種別、目的の台帳 |
| `docs/inventory/docs_inventory.md` | 資料状態の棚卸し。`current`, `reference`, `archive`, `deprecated` を管理 |

## 管理ドキュメントの構造

推奨する `docs/` 直下の構成。

```text
docs/
  decisions/
  goals/
  inventory/
  plans/
  reports/
  runbooks/
  tasks/
```

### docs/goals/

Goal 正本、Goal 候補、Goal ごとの契約・状態・Cycle 記録を管理する。

代表ファイル:

- `goal_index.md`
- `goal_candidates.md`
- `goal_candidate_history.md`
- `templates/*.md`
- `GOAL-xxxx/goal_contract.md`
- `GOAL-xxxx/goal_state.md`
- `GOAL-xxxx/goal_decision_list_01.md`
- `GOAL-xxxx/goal_question_list_01.md`
- `GOAL-xxxx/cycle_01/cycle_plan.md`
- `GOAL-xxxx/cycle_01/cycle_result.md`

### docs/tasks/

Task ボード、課題バックログ、Task ごとの brief / decision / question / report を管理する。

代表ファイル:

- `task_board.md`
- `issue_backlog.md`
- `templates/*.md`
- `active/TASK-ID/`
- `blocked/TASK-ID/`
- `completed/TASK-ID/`

### docs/decisions/

横断的な Decision Log を管理する。

代表ファイル:

- `decision_log.md`

### docs/inventory/

成果物と資料状態を管理する。

代表ファイル:

- `artifact_index.md`
- `docs_inventory.md`
- `artifact_archive_index.md`
- `docs_archive_index.md`
- `data_lineage_index.md`

### docs/runbooks/

運用手順、開始プロンプト、検証手順を置く。

### docs/plans/

計画資料を置く。

### docs/reports/

レポート類を置く。

## 管理ドキュメントの記載内容

### project_index.md

プロジェクト全体の入口。

記載内容:

- 正本入口の一覧
- Goal 一覧、Goal 候補、Task 一覧、残課題、Decision、成果物、資料棚卸しへのリンク
- 運用ルール
- 最新更新履歴

### goal_index.md

ユーザー承認済み Goal の正本。

記載内容:

- 進行中 Goal
- 承認済み Goal
- 完了済み Goal
- 停止中 / 中止 Goal
- 各 Goal の契約ファイル、状態ファイル、最終レポートへのリンク

### goal_candidates.md

AIエージェントが提案し、まだユーザー承認または正式化されていない Goal 候補の置き場。

記載内容:

- 候補表
- `GC-xxxx 詳細` 節
- Goal 名
- Goal 本文
- 対応マイルストーン
- 推奨成果物
- 非対象
- 推奨成功条件
- ルール

### task_board.md

Task 状態の正本。

記載内容:

- 進行中 Task
- 予定 Task
- 完了済み Task
- 停止中 Task
- 延期 Task
- Task ID、Task 名、Goal、Cycle、状態、優先度、Task ディレクトリ

### issue_backlog.md

横断的な残課題の正本。

記載内容:

- 未解決課題
- resolved / blocked / known limitation などの課題状態
- 参照元
- 所有者
- 次アクション
- 更新履歴
- 状態値
- 運用ルール

状態値:

- `open`
- `resolved`
- `deferred`
- `blocked`
- `converted_to_task`
- `known_limitation`

### decision_log.md

Goal や Task をまたぐ横断的な決定履歴。

記載内容:

- Decision ID
- 日付
- 範囲
- 決定
- 理由
- 参照元
- ルール

ルール:

- Task 内だけで閉じる判断は Task decision list に残す。
- Goal 全体に影響する判断は Goal decision list とこの log へ反映する。
- `AGENTS.md`、評価基準、安全境界に関わる判断は必ずここへ記録する。

### artifact_index.md

成果物の所在を管理する台帳。

記載内容:

- 成果物 ID
- Goal
- Cycle
- Task
- パス
- 種別
- 目的
- 作成日

### docs_inventory.md

資料状態の棚卸し台帳。

記載内容:

- 資料
- 状態
- 目的
- 所有者
- 最終確認日
- メモ

状態値:

- `current`
- `reference`
- `archive`
- `deprecated`

## 記載ルール

### Goal 候補ルール

- Goal 候補は `goal_candidates.md` に置く。
- 正式化されるまで `goal_index.md` に入れない。
- 新規 Goal 候補は、候補表の 1 行だけで終わらせない。
- 必ず `GC-xxxx 詳細` 節を追加する。
- 詳細節には最低限、以下を含める。
  - `Goal名`
  - `Goal本文`
  - `対応マイルストーン`
  - `推奨成果物`
  - `非対象`
  - `推奨成功条件`
- secrets、外部アカウント操作、破壊的変更、新規依存、長時間実行などの安全境界は、関係が薄い場合でも非対象または承認ゲートとして明示する。
- 詳細節を書けないものは Goal 候補ではなく、課題メモまたは調査メモとして扱う。

### Goal ルール

- `goal_index.md` にはユーザー承認済み Goal だけを載せる。
- Goal は成功条件、非対象、停止条件、承認ゲートを必ず持つ。
- Goal の成功条件や評価基準を変更する場合はユーザー承認を必須にする。

### Cycle ルール

Cycle 開始時:

1. `goal_contract.md` と `goal_state.md` を読む。
2. 直近の `cycle_result.md` と `issue_backlog.md` を確認する。
3. `cycle_plan.md` に Task 一覧、Agent 分担、承認ゲートを書く。
4. Blocking な質問がある場合は停止する。

Cycle 終了時:

1. Task 状態を `completed` / `blocked` / `deferred` / `canceled` に分類する。
2. 検証結果と未実行検証を記録する。
3. `artifact_index.md` と `issue_backlog.md` を更新する。
4. `goal_state.md` に達成度と次アクションを反映する。

### 決め事優先ルール

1. まず `decision_list` を作成する。
2. Agent が既存資料・既存ルール・目的から決められることは質問にしない。
3. 各 Decision に `Decision Authority` を付ける。
4. `needs_user_decision` / `blocked` だけを `question_list` に抽出する。
5. `Blocking=yes` かつ `User Confirmation=pending` の質問がある場合、実装や次 Cycle へ進まない。
6. ユーザー回答後、`question_list`, `decision_list`, `goal_contract`, `cycle_plan`, `task_brief` へ反映する。

### 質問リストルール

- 質問リストのファイル名に回答状態を含めない。
- 状態はファイル内の Metadata と Answer Summary で管理する。
- 回答欄には Agent の推奨回答をあらかじめ記入する。
- 推奨回答が入っていても、`User Confirmation=confirmed` になるまでは承認済み扱いにしない。

### 課題バックログルール

- 課題 ID は再利用しない。
- 課題は削除せず、状態と判断履歴を残す。
- Goal / Cycle / Task で見つかった未解決事項を `issue_backlog.md` へ反映する。

### Worker ルール

Worker に作業を渡す場合は、以下を明示する。

- 担当範囲
- 編集許可範囲
- 編集禁止範囲
- 必須報告項目

Worker の編集禁止範囲の例:

- `AGENTS.md`
- `docs/goals/*/goal_state.md`
- `docs/tasks/issue_backlog.md`
- secrets と `.env`
- 明示的に割り当てられていない migration
- 承認されていない外部操作

Worker の必須報告項目:

1. 変更ファイル
2. 実装概要
3. 実行した検証
4. 未実行の検証
5. 行った判断
6. 発見した未解決課題
7. Orchestrator 向け統合メモ

## テンプレート一覧

別プロジェクト展開パッケージに含めるなら、このテンプレート群が核になる。

### Goal 系

```text
docs/goals/templates/goal_contract_template.md
docs/goals/templates/goal_state_template.md
docs/goals/templates/goal_decision_list_template.md
docs/goals/templates/goal_question_list_template.md
docs/goals/templates/cycle_plan_template.md
docs/goals/templates/cycle_result_template.md
```

### Task 系

```text
docs/tasks/templates/task_brief_template.md
docs/tasks/templates/task_decision_list_template.md
docs/tasks/templates/task_question_list_template.md
docs/tasks/templates/implementation_plan_template.md
docs/tasks/templates/completion_report_template.md
docs/tasks/templates/worker_assignment_template.md
```

## テンプレートパッケージの推奨最小構成

スクリプトで別プロジェクトへ展開するなら、最小構成は以下。

```text
AGENTS.md
docs/project_index.md
docs/goals/goal_index.md
docs/goals/goal_candidates.md
docs/goals/goal_candidate_history.md
docs/goals/templates/*.md
docs/tasks/task_board.md
docs/tasks/issue_backlog.md
docs/tasks/templates/*.md
docs/decisions/decision_log.md
docs/inventory/artifact_index.md
docs/inventory/docs_inventory.md
docs/runbooks/README.md
```

既存プロジェクト固有の大量履歴、完了済み `GOAL-xxxx/`、`T-IMPL-xxx/`、成果物実体はテンプレートパッケージには入れない方がよい。

代わりに、初期サンプルとして 1 Goal / 1 Task だけを入れると、展開後に使い方が分かりやすい。

## 初期展開パッケージで空に近くしてよいファイル

以下は構造だけ残し、既存プロジェクト固有の履歴を削るのがよい。

- `docs/goals/goal_index.md`
- `docs/goals/goal_candidates.md`
- `docs/goals/goal_candidate_history.md`
- `docs/tasks/task_board.md`
- `docs/tasks/issue_backlog.md`
- `docs/decisions/decision_log.md`
- `docs/inventory/artifact_index.md`
- `docs/inventory/docs_inventory.md`

## 初期展開パッケージに残すべき思想

特に移植価値が高い思想は以下。

- Goal 候補と正式 Goal を分ける。
- Goal の active 化はユーザー承認後だけにする。
- Goal に成功条件、非対象、停止条件、承認ゲートを持たせる。
- Task 開始前に decision list を作る。
- 質問は decision list から派生させる。
- Blocking 質問がある場合は実装しない。
- 失敗や制約を消さずに backlog / result / state へ残す。
- 正本資料は最後に主担当のAIエージェントまたは Orchestrator が更新する。
- 大量成果物は artifact index に全件記録せず、入口と manifest / lineage を記録する。

