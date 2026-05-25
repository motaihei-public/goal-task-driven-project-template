# Goal 駆動 + Task 駆動プロジェクト運用説明

この資料は、本パッケージで展開されるプロジェクトの運用方式と、同梱テンプレートの役割を説明するものです。

## 対象パッケージ

```text
C:\temp\goal-task-project-template-package
```

## パッケージの目的

このパッケージは、Goal 駆動 + Task 駆動の運用ルールを持つ新規プロジェクトを自動作成するための雛形です。

作成されるプロジェクトには、以下が含まれます。

- ルート `AGENTS.md`
- Goal 管理資料
- Task 管理資料
- 決定ログ
- 課題バックログ
- 成果物索引
- 資料棚卸し
- Goal / Task 用テンプレート
- Git 初期化済みの作業ツリー

## 実行入口

実行入口は次の cmd ファイルです。

```text
deploy.cmd
```

ダブルクリックで実行できます。

コマンドラインから実行する場合:

```cmd
deploy.cmd C:\workspace\repos MyProject01
```

## 入力パラメータ

展開時に必要なパラメータは 2 つです。

| パラメータ | 内容 | 例 |
| --- | --- | --- |
| 展開先フォルダパス | 新規プロジェクトの親フォルダ | `C:\workspace\repos` |
| プロジェクト名 | 半角英数字のみの名前 | `MyProject01` |

引数なしで `deploy.cmd` を実行した場合は、対話入力でこの 2 つを求めます。

## プロジェクト名ルール

プロジェクト名は半角英数字のみ許可されます。

許可される例:

- `MyProject01`
- `SampleApp`
- `Project2026`

許可されない例:

- `my-project`
- `my_project`
- `My Project`
- `サンプル`
- `Sample１`

入力されたプロジェクト名は、小文字のケバブケースに変換され、プロジェクトルートフォルダ名になります。

| 入力 | 作成されるフォルダ |
| --- | --- |
| `MyProject01` | `my-project01` |
| `SampleApp` | `sample-app` |
| `Project2026` | `project2026` |

## スクリプト構成

| ファイル | 役割 | エンコード |
| --- | --- | --- |
| `deploy.cmd` | ダブルクリック用の入口。引数取得と PowerShell 呼び出しを行う | CP932 / Shift-JIS |
| `scripts/deploy.ps1` | 展開先作成、テンプレートコピー、プレースホルダ置換、Git 初期化を行う | CP932 / Shift-JIS |

## 展開時の処理

`deploy.cmd` から `scripts/deploy.ps1` が呼び出され、次の順で処理されます。

1. 展開先フォルダパスを確認する。
2. プロジェクト名が半角英数字のみか検証する。
3. プロジェクト名を小文字ケバブケースへ変換する。
4. 展開先配下にプロジェクトルートフォルダを作成する。
5. `templates/project` 配下のテンプレートをコピーする。
6. 各資料内のプレースホルダを置換する。
7. `git init` を実行する。
8. `git add .` を実行する。
9. 可能であれば初回コミットを作成する。

Git が存在しない場合はエラーになります。

Git の `user.name` / `user.email` 未設定などで初回コミットに失敗した場合でも、プロジェクトファイルと Git リポジトリ初期化は作成済みとして扱います。必要な Git 設定を行った後、手動でコミットしてください。

## プレースホルダ

テンプレート内では以下のプレースホルダを使用します。

| プレースホルダ | 置換内容 |
| --- | --- |
| `{{PROJECT_NAME}}` | 入力されたプロジェクト名 |
| `{{PROJECT_SLUG}}` | 小文字ケバブケースへ変換したプロジェクト名 |
| `{{CREATED_DATE}}` | 展開日 |

## 展開されるプロジェクト構成

```text
<project-root>/
  .gitattributes
  .gitignore
  AGENTS.md
  README.md
  docs/
    project_index.md
    decisions/
      decision_log.md
    goals/
      goal_index.md
      goal_candidates.md
      goal_candidate_history.md
      templates/
        goal_contract_template.md
        goal_state_template.md
        goal_decision_list_template.md
        goal_question_list_template.md
        cycle_plan_template.md
        cycle_result_template.md
    inventory/
      artifact_index.md
      docs_inventory.md
      artifact_archive_index.md
      docs_archive_index.md
      data_lineage_index.md
    plans/
      README.md
    reports/
      README.md
    runbooks/
      README.md
    tasks/
      task_board.md
      issue_backlog.md
      templates/
        task_brief_template.md
        task_decision_list_template.md
        task_question_list_template.md
        implementation_plan_template.md
        completion_report_template.md
        worker_assignment_template.md
```

## AGENTS.md の役割

展開後の `AGENTS.md` は、プロジェクトの運用ルールを定義する正本です。

主な内容:

- Goal はユーザー承認によって正式化する。
- AIエージェントは Goal 候補を提案できるが、未承認のまま active 化しない。
- Goal には成功条件、非対象、停止条件、承認ゲートを必ず持たせる。
- Cycle は Goal 状態を読んで次アクションを選ぶ。
- Task は実作業単位として、完了条件と検証方法を持つ。
- Task 開始時は decision list を先に作る。
- 質問リストは decision list から派生させる。
- Blocking 質問がある場合は停止する。
- 未解決課題、既知制約、失敗結果は削除せず記録する。

## 正本資料一覧

| 資料 | 役割 |
| --- | --- |
| `docs/project_index.md` | プロジェクト全体の入口 |
| `docs/goals/goal_index.md` | ユーザー承認済み Goal の正本 |
| `docs/goals/goal_candidates.md` | AIエージェントが提案した Goal 候補 |
| `docs/tasks/task_board.md` | 実行中・予定・停止中・完了 Task の正本 |
| `docs/tasks/issue_backlog.md` | 横断的な残課題 |
| `docs/decisions/decision_log.md` | 横断的な決定履歴 |
| `docs/inventory/artifact_index.md` | 重要成果物の所在 |
| `docs/inventory/docs_inventory.md` | 資料状態の棚卸し |

## Goal 駆動 + Task 駆動の基本フロー

1. AIエージェントまたはユーザーが Goal 候補を作る。
2. 未承認の Goal 候補は `docs/goals/goal_candidates.md` に記録する。
3. ユーザー承認後、正式 Goal として `docs/goals/goal_index.md` に登録する。
4. Goal ごとに `goal_contract.md`, `goal_state.md`, `goal_decision_list_01.md`, `goal_question_list_01.md` を作る。
5. Cycle 開始時に `cycle_plan.md` を作る。
6. Cycle 内で Task を作成し、Task ごとに decision list / question list / brief を作る。
7. Blocking 質問があれば停止し、チャットと資料で詳細を提示する。
8. 承認済みスコープ内で実装・調査・検証を行う。
9. Task 完了時に `completion_report.md` を作る。
10. Cycle 終了時に `cycle_result.md` を作り、正本資料へ結果を反映する。

## Goal 候補ルール

- Goal 候補は `goal_candidates.md` に置く。
- 正式化されるまで `goal_index.md` に入れない。
- 新規 Goal 候補は、候補表の 1 行だけで終わらせない。
- 必ず `GC-xxxx 詳細` 節を追加する。
- 詳細節には最低限、次を含める。
  - Goal 名
  - Goal 本文
  - 対応マイルストーン
  - 推奨成果物
  - 非対象
  - 推奨成功条件
- secrets、外部アカウント操作、破壊的変更、新規依存、長時間実行などの安全境界は、非対象または承認ゲートとして明示する。

## Cycle ルール

Cycle 開始時:

1. `goal_contract.md` と `goal_state.md` を読む。
2. 直近の `cycle_result.md` と `issue_backlog.md` を確認する。
3. `cycle_plan.md` に Task 一覧、Agent 分担、承認ゲート、検証計画を書く。
4. Blocking な質問がある場合は停止する。

Cycle 終了時:

1. Task 状態を `completed`, `blocked`, `deferred`, `canceled` に分類する。
2. 検証結果と未実行検証を記録する。
3. `artifact_index.md` と `issue_backlog.md` を更新する。
4. `goal_state.md` に達成度と次アクションを反映する。

## 決め事優先ルール

1. まず `decision_list` を作成する。
2. Agent が既存資料・既存ルール・目的から決められることは質問にしない。
3. 各 Decision に `Decision Authority` を付ける。
4. `needs_user_decision` / `blocked` だけを `question_list` に抽出する。
5. `Blocking=yes` かつ `User Confirmation=pending` の質問がある場合、実装や次 Cycle へ進まない。
6. ユーザー回答後、`question_list`, `decision_list`, `goal_contract`, `cycle_plan`, `task_brief` へ反映する。

## Blocking 発生時の記録

Blocking が発生した場合、次の両方を行います。

- チャットで停止理由、判断点、推奨回答をユーザーへ提示する。
- 資料へ Blocking 理由、質問意図、推奨回答、未実行検証、次アクションを記録する。

主な記録先:

- `goal_question_list_01.md`
- `task_question_list_01.md`
- `goal_decision_list_01.md`
- `task_decision_list_01.md`
- `docs/tasks/issue_backlog.md`
- `cycle_result.md`
- `completion_report.md`

## テンプレートパッケージに含まれる Goal 系テンプレート

```text
docs/goals/templates/goal_contract_template.md
docs/goals/templates/goal_state_template.md
docs/goals/templates/goal_decision_list_template.md
docs/goals/templates/goal_question_list_template.md
docs/goals/templates/cycle_plan_template.md
docs/goals/templates/cycle_result_template.md
```

## テンプレートパッケージに含まれる Task 系テンプレート

```text
docs/tasks/templates/task_brief_template.md
docs/tasks/templates/task_decision_list_template.md
docs/tasks/templates/task_question_list_template.md
docs/tasks/templates/implementation_plan_template.md
docs/tasks/templates/completion_report_template.md
docs/tasks/templates/worker_assignment_template.md
```

## 安全境界

以下はユーザー承認なしに進めません。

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

