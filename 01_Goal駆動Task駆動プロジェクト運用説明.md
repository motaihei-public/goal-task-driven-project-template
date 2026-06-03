# Goal 駆動 + Task 駆動プロジェクト運用説明

この資料は、本パッケージで展開されるプロジェクトの運用方式と、同梱テンプレートの役割を説明するものです。

本パッケージは、実プロジェクトで育った運用の考え方を、内容を薄めて一般化した紹介用テンプレートです。

展開先プロジェクト固有の文脈を完全に拾い切ることは目的にしていません。

導入後は、各プロジェクトの正本資料と安全境界に合わせて調整する前提です。

## 主な用語

| 用語 | 意味 |
| --- | --- |
| DGC | Draft Goal Candidate。正式なGoal候補にする前のドラフト候補。 |
| GC | Goal Candidate。ユーザー承認前の正式Goal候補。 |
| Goal | ユーザー承認済みの目的単位。成功条件、非対象、停止条件を持つ。 |
| Cycle | 1つのGoalを進めるための短い実行単位。計画と結果を残す。 |
| Task | Cycle内の具体的な作業単位。状態別ディレクトリで管理する。 |
| Blocking | ユーザー判断や外部条件が必要で、AIエージェントが自動で進めない状態。 |
| 正本資料 | プロジェクト状態、判断、成果物の基準になるMarkdown資料群。 |

## 対象パッケージ

```text
C:\workspace\repos\goal-task-driven-project-template\package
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
- 進行管理用 Codex スキル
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
| `deploy.cmd` | ダブルクリック用の入口。引数取得と PowerShell 呼び出しを行う。最後に一時停止する | ASCII 互換 |
| `scripts/deploy.ps1` | 展開先作成、テンプレートコピー、プレースホルダ置換、Git 初期化を行う | UTF-8 |

## 展開時の処理

`deploy.cmd` から `scripts/deploy.ps1` が呼び出され、次の順で処理されます。

1. 展開先フォルダパスを確認する。
2. プロジェクト名が半角英数字のみか検証する。
3. プロジェクト名を小文字ケバブケースへ変換する。
4. 展開先配下にプロジェクトルートフォルダを作成する。
5. `templates/project` 配下のテンプレートをコピーする。
6. Markdown、PowerShell、cmd、YAML などのテキストファイル内のプレースホルダを置換する。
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
  .codex/
    skills/
      start-next-goal/
        SKILL.md
        agents/
          openai.yaml
        references/
          goal-flow.md
      refine-goal-candidate/
        SKILL.md
        agents/
          openai.yaml
      project-status-goals/
        SKILL.md
        agents/
          openai.yaml
        references/
          status-output.md
        scripts/
          project_status_snapshot.py
      goal-task-project-review/
        SKILL.md
        agents/
          openai.yaml
        references/
          planning-artifacts.md
          review-workflow.md
      commit-with-plan/
        SKILL.md
        agents/
          openai.yaml
        references/
          commit-workflow.md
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
      active/
      blocked/
      completed/
      deferred/
      archive/
      templates/
        task_brief_template.md
        task_decision_list_template.md
        task_question_list_template.md
        implementation_plan_template.md
        completion_report_template.md
        worker_assignment_template.md
```

## 同梱 Codex スキル

作成されるプロジェクトには、Goal 駆動 + Task 駆動の運用を進めるためのローカル Codex スキルが同梱されます。

| スキル | 用途 |
| --- | --- |
| `.codex/skills/start-next-goal` | Goal 候補の確認、正式化、Cycle / Task 開始、完了処理を支援する |
| `.codex/skills/refine-goal-candidate` | DGC / GC の正式化前詳細化、Blocking 質問洗い出し、承認判断材料の整理を支援する |
| `.codex/skills/project-status-goals` | Goal / Task / Issue / 候補の状況確認を支援する |
| `.codex/skills/goal-task-project-review` | 資料棚卸し、計画・判断ログ・索引更新を支援する |
| `.codex/skills/commit-with-plan` | 意味単位のコミット計画、検証、ステージング、コミットを支援する |

`.gitignore` は `.codex/` 配下のローカル状態を原則として除外しますが、`.codex/skills/**` は初回コミットに含めるため追跡対象に戻します。これにより、新規プロジェクトを作成した直後から同じ進行管理スキルを使えます。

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
| `docs/goals/goal_candidates.md` | DGC と未承認 GC の置き場 |
| `docs/goals/goal_candidate_history.md` | 完了済み GC 履歴と DGC 採番台帳 |
| `docs/tasks/task_board.md` | 実行中・予定・停止中・完了 Task の正本 |
| `docs/tasks/active/`, `blocked/`, `completed/`, `deferred/` | Task 詳細資料の状態別置き場 |
| `docs/tasks/issue_backlog.md` | 横断的な残課題 |
| `docs/decisions/decision_log.md` | 横断的な決定履歴 |
| `docs/inventory/artifact_index.md` | 重要成果物の所在 |
| `docs/inventory/docs_inventory.md` | 資料状態の棚卸し |

## 展開確認済みの状態

2026-05-28 時点で、次の試験展開を確認済みです。

```text
C:\goal-task-template-script-test\script-check01
```

確認内容:

- `deploy.cmd` 経由で展開できる。
- Git 初期化と初回コミットが作成される。
- `.codex/skills` 配下 16 ファイルが初回コミットに含まれる。
- `README.md` などの `{{PROJECT_NAME}}`, `{{PROJECT_SLUG}}`, `{{CREATED_DATE}}` が置換される。
- `.codex/skills/project-status-goals/scripts/project_status_snapshot.py --root <project-root>` が正常実行できる。

## Goal 駆動 + Task 駆動の基本フロー

1. AIエージェントまたはユーザーが DGC または GC を作る。
2. 正式 Goal 候補にする前の構想は `DGC-xxxx` として `docs/goals/goal_candidates.md` に記録する。
3. 正式化前の Goal 候補は `GC-xxxx` として `docs/goals/goal_candidates.md` に記録する。
4. ユーザー承認後、正式 Goal として `docs/goals/goal_index.md` に登録する。
5. 正式化だけの依頼では `approved` の未開始状態として止める。
6. 開始指示がある場合に、Goal ごとに `goal_contract.md`, `goal_state.md`, `goal_decision_list_01.md`, `goal_question_list_01.md` を作る。
7. Cycle 開始時に `cycle_plan.md` を作る。
8. Cycle 内で Task を作成し、`docs/tasks/active/T-xxxx/` に decision list / question list / brief を作る。
9. Blocking 質問があれば停止し、チャットと資料で詳細を提示する。
10. 承認済みスコープ内で実装・調査・検証を行う。
11. Task 完了時に `completion_report.md` を作り、Task 資料を `docs/tasks/completed/T-xxxx/` へ移す。
12. Cycle 終了時に `cycle_result.md` を作り、正本資料へ結果を反映する。

## Goal 候補ルール

- DGC と GC は `goal_candidates.md` に置く。
- DGC は正式 Goal 候補にする前のドラフトであり、`goal_index.md` に入れない。
- GC はユーザー承認前の正式 Goal 候補であり、正式化されるまで `goal_index.md` に入れない。
- 新規 GC は、候補表の 1 行だけで終わらせない。
- 必ず `GC-xxxx 詳細` 節を追加する。
- GC 詳細節には最低限、次を含める。
  - Goal 名
  - Goal 本文
  - 詳細仕様
  - 対応マイルストーン
  - 推奨成果物
  - 非対象
  - 推奨成功条件
  - 失敗時の扱い
  - Blocking 質問候補
  - Blocking 質問なしと判断する場合の確認根拠
- 新規 DGC は、ドラフト表の 1 行だけで終わらせない。
- 必ず `DGC-xxxx 詳細` 節を追加する。
- DGC 詳細節には最低限、次を含める。
  - Draft Goal 名
  - 位置づけ
  - 想定される Goal 候補
  - 昇格条件
  - 昇格禁止条件
  - 推奨成果物
  - 非対象
  - 状態
- secrets、外部アカウント操作、破壊的変更、新規依存、長時間実行などの安全境界は、非対象または承認ゲートとして明示する。
- 完了済み GC は `goal_candidate_history.md` へ移し、`goal_candidates.md` に残さない。
- DGC を GC へ昇格した場合は、DGC 採番台帳へ記録し、DGC ID を再利用しない。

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
