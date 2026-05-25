# ユーザー承認タイミングと Codex 自動化範囲

この資料は、本パッケージで展開される Goal 駆動 + Task 駆動プロジェクトにおいて、どこでユーザー承認が必要になり、どこを Codex が自動化できるかを整理したものです。

## 全体シーケンス

```mermaid
sequenceDiagram
    autonumber
    actor User as ユーザー
    participant Codex as Codex
    participant GC as goal_candidates.md
    participant GI as goal_index.md
    participant GoalDocs as GOAL-xxxx 資料
    participant TaskDocs as Task 資料
    participant Canon as 正本資料群

    User->>Codex: 課題・目的・作業方針を相談
    Codex->>Codex: AGENTS.md・正本資料・既存資料を確認
    Codex->>GC: Goal 候補を提案・記録
    Note over Codex,GC: Codex 自動化範囲<br/>候補表だけでなく GC-xxxx 詳細節も作成

    Codex-->>User: Goal 候補と推奨成功条件を提示
    User->>Codex: Goal 正式化を承認
    Note over User,Codex: ユーザー承認ゲート<br/>未承認 Goal は goal_index.md へ入れない

    Codex->>GI: 承認済み Goal として登録
    Codex->>GoalDocs: goal_contract / goal_state / decision_list / question_list を作成
    Note over Codex,GoalDocs: Codex 自動化範囲<br/>契約・状態・初期 Decision を正本化

    Codex->>GoalDocs: goal_decision_list を作成
    Codex->>GoalDocs: needs_user_decision / blocked のみ question_list へ抽出

    alt Blocking 質問あり
        Codex->>GoalDocs: Blocking 理由・質問意図・推奨回答を資料へ記録
        Codex->>Canon: 横断課題なら issue_backlog へ記録
        Codex-->>User: チャットで停止理由・判断点・推奨回答を提示
        User->>Codex: 回答・承認
        Note over User,Codex: ユーザー承認ゲート<br/>User Confirmation=confirmed まで進行停止
        Codex->>GoalDocs: question_list / decision_list / contract へ反映
    else Blocking 質問なし
        Codex->>Codex: 既存ルールから決められる範囲で続行
    end

    User->>Codex: Cycle 開始を承認または作業開始を指示
    Note over User,Codex: ユーザー承認ゲート<br/>approved Goal の active 化・Cycle 開始

    Codex->>GoalDocs: cycle_plan.md を作成
    Codex->>TaskDocs: task_brief / task_decision_list / task_question_list を作成
    Note over Codex,TaskDocs: Codex 自動化範囲<br/>Task 分解・完了条件・検証計画を作成

    Codex->>TaskDocs: Task decision_list を作成
    Codex->>TaskDocs: needs_user_decision / blocked のみ question_list へ抽出

    alt Task に Blocking 質問あり
        Codex->>TaskDocs: Blocking 理由・質問意図・推奨回答を資料へ記録
        Codex->>Canon: 横断課題なら issue_backlog へ記録
        Codex-->>User: チャットで Task 停止理由・判断点・推奨回答を提示
        User->>Codex: 回答・承認
        Note over User,Codex: ユーザー承認ゲート<br/>未承認のまま実装へ進まない
        Codex->>TaskDocs: 回答を Task 資料へ反映
    else Task に Blocking 質問なし
        Codex->>Codex: 実装・調査・検証へ進む
    end

    Codex->>Codex: 実装・ドキュメント更新・検証
    Note over Codex: Codex 自動化範囲<br/>承認済みスコープ内の編集・テスト・調査

    alt 安全境界に触れる
        Codex->>GoalDocs: 承認が必要な理由・影響・停止条件を資料へ記録
        Codex-->>User: チャットで個別承認を要求
        User->>Codex: 承認または却下
        Note over User,Codex: ユーザー承認ゲート<br/>secrets / 外部操作 / 破壊的変更 / 新規依存 / 長時間実行など
    else 安全境界に触れない
        Codex->>Codex: 予定範囲内で続行
    end

    Codex->>TaskDocs: completion_report.md を作成・更新
    Codex->>GoalDocs: cycle_result.md を作成・更新
    Codex->>Canon: task_board / issue_backlog / decision_log / artifact_index / docs_inventory を更新
    Codex->>GoalDocs: goal_state.md を更新
    Note over Codex,Canon: Codex 自動化範囲<br/>結果・未解決課題・成果物所在を正本へ反映

    alt Goal 完了条件を満たす
        Codex->>GI: Goal を completed へ更新
        Codex-->>User: 完了報告
    else 継続または blocked
        Codex->>GoalDocs: 次アクションを記録
        Codex-->>User: 次アクション・ブロッカーを報告
    end
```

## 承認済み Goal の自動連続実行シーケンス

ユーザーが明示的に「承認済み Goal を連続実行してよい」と指示した場合だけ適用します。

```mermaid
sequenceDiagram
    autonumber
    actor User as ユーザー
    participant Codex as Codex
    participant GI as goal_index.md
    participant GoalDocs as GOAL-xxxx 資料
    participant TaskDocs as Task 資料
    participant Canon as 正本資料群
    participant Git as Git

    User->>Codex: 承認済み Goal の連続実行を明示
    Note over User,Codex: ユーザー承認ゲート<br/>この指示がない限り自動連続実行しない

    Codex->>GI: approved Goal のみ抽出
    Note over Codex,GI: Codex 自動化範囲<br/>proposed / blocked / canceled / 未承認候補は対象外

    loop 1 Goal ごとに処理
        Codex->>GoalDocs: goal_contract / goal_state / 直近 cycle_result を確認
        Codex->>Canon: issue_backlog / Blocking 質問 / 承認ゲートを確認

        alt Blocking 質問・未承認 Decision・安全境界あり
            Codex->>GoalDocs: 停止理由・未承認 Decision・必要承認を資料へ記録
            Codex->>Canon: 横断課題なら issue_backlog へ記録
            Codex-->>User: チャットで停止理由と承認要求を提示
            Note over User,Codex: ユーザー承認ゲート<br/>ここで連続実行を停止
        else 継続可能
            Codex->>GoalDocs: cycle_plan.md を作成
            Codex->>TaskDocs: Task 資料を作成
            Codex->>Codex: 実装・検証
            Codex->>TaskDocs: completion_report.md を更新
            Codex->>GoalDocs: cycle_result.md / goal_state.md を更新
            Codex->>Canon: task_board / artifact_index / docs_inventory / issue_backlog / decision_log を更新

            alt ユーザーがコミットを明示している
                Codex->>Git: Goal 単位で差分確認・コミット
                alt コミット成功
                    Git-->>Codex: commit sha
                    Codex->>Codex: 次の approved Goal へ進行可能
                else コミット失敗
                    Codex->>GoalDocs: コミット失敗理由と未完了状態を記録
                    Codex-->>User: 失敗理由を報告して停止
                    Note over Codex,User: 自動連続実行停止<br/>未コミットのまま次 Goal へ進まない
                end
            else コミット指示なし
                Codex-->>User: 差分と次 Goal 継続可否を報告
                Note over Codex,User: 運用上はここで停止または確認推奨
            end
        end
    end
```

## 安全境界の承認シーケンス

以下に触れる場合、Codex は自動で進めずユーザー承認を待ちます。

- secrets / API key / 外部アカウント操作
- schema 変更 / データ移行 / 破壊的操作
- 評価基準・成功条件の変更
- `AGENTS.md` や開発運用ルールの変更
- 新規依存ライブラリの追加
- 長時間実行
- 大容量 artifact 生成
- 本番環境操作
- 課金・支払い・権限変更などの外部影響を伴う操作
- 自動 promotion
- active switching

```mermaid
sequenceDiagram
    autonumber
    actor User as ユーザー
    participant Codex as Codex
    participant Docs as Goal / Task 資料
    participant Work as 実作業

    Codex->>Docs: Goal 契約・Task 概要・承認ゲートを確認
    Codex->>Codex: 作業が安全境界に触れるか判定

    alt 安全境界に触れない
        Codex->>Work: 承認済みスコープ内で実行
        Work-->>Codex: 結果
        Codex->>Docs: 結果と検証を記録
    else 安全境界に触れる
        Codex->>Docs: 承認が必要な理由・影響・推奨方針を資料へ記録
        Codex-->>User: チャットで承認が必要な理由・影響・推奨方針を提示
        User->>Codex: 承認 / 却下 / 代替指示

        alt 承認
            Codex->>Docs: 承認内容を question_list / decision_list / contract に反映
            Codex->>Work: 承認範囲内で実行
            Work-->>Codex: 結果
            Codex->>Docs: 結果・検証・未解決課題を記録
        else 却下または保留
            Codex->>Docs: blocked / deferred として記録
            Codex-->>User: 停止状態と次アクションを報告
        end
    end
```

## Blocking 発生時の詳細提示シーケンス

Blocking が発生した場合、チャットでユーザーへ詳細を提示し、同時に正本資料へ記録します。

```mermaid
sequenceDiagram
    autonumber
    participant Codex as Codex
    actor User as ユーザー
    participant DL as decision_list
    participant QL as question_list
    participant BL as issue_backlog
    participant Report as cycle_result / completion_report

    Codex->>DL: blocked / needs_user_decision の Decision を記録
    Codex->>QL: Blocking 質問として抽出
    Codex->>QL: 質問意図・推奨回答・停止対象を記録

    alt 横断課題または後続追跡が必要
        Codex->>BL: 課題 ID・要約・状態・参照元・次アクションを記録
    else Task または Goal 内で閉じる
        Codex->>Report: blocked 理由・未実行検証・次アクションを記録
    end

    Codex-->>User: チャットで停止理由・判断点・推奨回答を提示
    User->>Codex: 回答・承認・却下・保留

    alt 承認または回答確定
        Codex->>QL: User Confirmation=confirmed に更新
        Codex->>DL: Decision 状態を反映
        Codex->>Report: 再開条件または解決結果を記録
    else 却下または保留
        Codex->>QL: pending / rejected / deferred を記録
        Codex->>BL: blocked / deferred として追跡
        Codex-->>User: 停止状態と次アクションを報告
    end
```

## Codex が自動化できる部分

- 既存資料、正本資料、`AGENTS.md` の確認
- Goal 候補の作成
- Goal 候補詳細節の作成
- 承認済み Goal の正本登録
- Goal 契約、Goal 状態、決め事リスト、質問リストの作成
- Blocking 質問の抽出
- Blocking 理由、質問意図、推奨回答の資料化
- Cycle 計画の作成
- Task 概要、Task 決め事リスト、Task 質問リストの作成
- 承認済みスコープ内の実装、調査、検証
- 完了レポートの作成
- Cycle 結果の作成
- Task ボード、課題バックログ、決定ログ、成果物索引、資料棚卸しの更新
- Goal 状態の更新
- 明示指示がある場合の Goal 単位コミット準備

## ユーザー承認が必要な部分

- Goal 候補を正式 Goal にする時
- approved Goal を active 化し Cycle を開始する時
- Blocking 質問がある時
- `needs_user_decision` または `blocked` の Decision がある時
- 成功条件や評価基準を変更する時
- 安全境界に触れる時
- 承認済み Goal の自動連続実行を開始する時
- Goal 単位コミットや次 Goal 継続を明示する時

## 実パッケージとの対応

| 領域 | 実パッケージ内の対応 |
| --- | --- |
| 実行入口 | `deploy.cmd` |
| 展開処理 | `scripts/deploy.ps1` |
| プロジェクト運用ルール | `templates/project/AGENTS.md` |
| Goal 正本 | `templates/project/docs/goals/goal_index.md` |
| Goal 候補 | `templates/project/docs/goals/goal_candidates.md` |
| Task 正本 | `templates/project/docs/tasks/task_board.md` |
| Blocking 記録 | `question_list`, `decision_list`, `issue_backlog`, `cycle_result`, `completion_report` |
| 横断 Decision | `templates/project/docs/decisions/decision_log.md` |
| 成果物管理 | `templates/project/docs/inventory/artifact_index.md` |
| 資料管理 | `templates/project/docs/inventory/docs_inventory.md` |
