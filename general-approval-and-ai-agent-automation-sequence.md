# Goal + Task 運用におけるユーザー承認タイミングと AIエージェントによる自動化範囲

この資料は、Goal 駆動 + Task 駆動運用において、どこでユーザー承認が必要になり、どこを AIエージェントが自動的に進められるかを sequence diagram で整理したもの。

## 全体シーケンス

```mermaid
sequenceDiagram
    autonumber
    actor User as ユーザー
    participant Agent as AIエージェント
    participant GC as goal_candidates.md
    participant GI as goal_index.md
    participant GoalDocs as GOAL-xxxx 資料
    participant TaskDocs as Task 資料
    participant Canon as 正本資料群

    User->>Agent: 課題・目的・作業方針を相談
    Agent->>Agent: 既存資料・AGENTS.md・正本資料を確認
    Agent->>GC: Goal候補を提案・記録
    Note over Agent,GC: AIエージェントによる自動化範囲<br/>候補表だけでなく GC-xxxx 詳細節も作成

    Agent-->>User: Goal候補と推奨成功条件を提示
    User->>Agent: Goal正式化を承認
    Note over User,Agent: ユーザー承認ゲート<br/>未承認Goalは goal_index.md へ入れない

    Agent->>GI: 承認済みGoalとして登録
    Agent->>GoalDocs: goal_contract / goal_state / decision_list / question_list を作成
    Note over Agent,GoalDocs: AIエージェントによる自動化範囲<br/>契約・状態・初期Decisionを正本化

    Agent->>GoalDocs: goal_decision_list を作成
    Agent->>GoalDocs: needs_user_decision / blocked のみ question_list へ抽出

    alt Blocking質問あり
        Agent->>GoalDocs: Blocking理由・質問意図・推奨回答を資料へ記録
        Agent->>Canon: 横断課題なら issue_backlog へ記録
        Agent-->>User: チャットで停止理由・判断点・推奨回答を提示
        User->>Agent: 回答・承認
        Note over User,Agent: ユーザー承認ゲート<br/>User Confirmation=confirmed まで進行停止
        Agent->>GoalDocs: question_list / decision_list / contract へ反映
    else Blocking質問なし
        Agent->>Agent: 既存ルールから決められる範囲で続行
    end

    User->>Agent: Cycle開始を承認または作業開始を指示
    Note over User,Agent: ユーザー承認ゲート<br/>approved Goalのactive化・Cycle開始

    Agent->>GoalDocs: cycle_plan.md を作成
    Agent->>TaskDocs: task_brief / task_decision_list / task_question_list を作成
    Note over Agent,TaskDocs: AIエージェントによる自動化範囲<br/>Task分解・完了条件・検証計画を作成

    Agent->>TaskDocs: Task decision_list を作成
    Agent->>TaskDocs: needs_user_decision / blocked のみ question_list へ抽出

    alt TaskにBlocking質問あり
        Agent->>TaskDocs: Blocking理由・質問意図・推奨回答を資料へ記録
        Agent->>Canon: 横断課題なら issue_backlog へ記録
        Agent-->>User: チャットでTask停止理由・判断点・推奨回答を提示
        User->>Agent: 回答・承認
        Note over User,Agent: ユーザー承認ゲート<br/>未承認のまま実装へ進まない
        Agent->>TaskDocs: 回答をTask資料へ反映
    else TaskにBlocking質問なし
        Agent->>Agent: 実装・調査・検証へ進む
    end

    Agent->>Agent: 実装・ドキュメント更新・検証
    Note over Agent: AIエージェントによる自動化範囲<br/>承認済みスコープ内の編集・テスト・調査

    alt 安全境界に触れる
        Agent->>GoalDocs: 承認が必要な理由・影響・停止条件を資料へ記録
        Agent-->>User: チャットで個別承認を要求
        User->>Agent: 承認または却下
        Note over User,Agent: ユーザー承認ゲート<br/>secrets / 外部操作 / 破壊的変更 / 新規依存 / 長時間実行など
    else 安全境界に触れない
        Agent->>Agent: 予定範囲内で続行
    end

    Agent->>TaskDocs: completion_report.md を作成・更新
    Agent->>GoalDocs: cycle_result.md を作成・更新
    Agent->>Canon: task_board / issue_backlog / decision_log / artifact_index / docs_inventory を更新
    Agent->>GoalDocs: goal_state.md を更新
    Note over Agent,Canon: AIエージェントによる自動化範囲<br/>結果・未解決課題・成果物所在を正本へ反映

    alt Goal完了条件を満たす
        Agent->>GI: Goalをcompletedへ更新
        Agent-->>User: 完了報告
    else 継続またはBlocked
        Agent->>GoalDocs: 次アクションを記録
        Agent-->>User: 次アクション・ブロッカーを報告
    end
```

## 承認済み Goal の自動連続実行シーケンス

ユーザーが明示的に「承認済み Goal を連続実行してよい」と指示した場合だけ適用される。

```mermaid
sequenceDiagram
    autonumber
    actor User as ユーザー
    participant Agent as AIエージェント
    participant GI as goal_index.md
    participant GoalDocs as GOAL-xxxx 資料
    participant TaskDocs as Task 資料
    participant Canon as 正本資料群
    participant Git as Git

    User->>Agent: 承認済みGoalの連続実行を明示
    Note over User,Agent: ユーザー承認ゲート<br/>この指示がない限り自動連続実行しない

    Agent->>GI: approved Goalのみ抽出
    Note over Agent,GI: AIエージェントによる自動化範囲<br/>proposed / blocked / canceled / 未承認候補は対象外

    loop 1 Goalごとに処理
        Agent->>GoalDocs: goal_contract / goal_state / 直近cycle_resultを確認
        Agent->>Canon: issue_backlog / Blocking質問 / 承認ゲートを確認

        alt Blocking質問・未承認Decision・安全境界あり
            Agent->>GoalDocs: 停止理由・未承認Decision・必要承認を資料へ記録
            Agent->>Canon: 横断課題なら issue_backlog へ記録
            Agent-->>User: チャットで停止理由と承認要求を提示
            Note over User,Agent: ユーザー承認ゲート<br/>ここで連続実行を停止
        else 継続可能
            Agent->>GoalDocs: cycle_plan.md を作成
            Agent->>TaskDocs: Task資料を作成
            Agent->>Agent: 実装・検証
            Agent->>TaskDocs: completion_report.md を更新
            Agent->>GoalDocs: cycle_result.md / goal_state.md を更新
            Agent->>Canon: task_board / artifact_index / docs_inventory / issue_backlog / decision_log を更新

            alt ユーザーがコミットを明示している
                Agent->>Git: Goal単位で差分確認・コミット
                alt コミット成功
                    Git-->>Agent: commit sha
                    Agent->>Agent: 次のapproved Goalへ進行可能
                else コミット失敗
                    Agent->>GoalDocs: コミット失敗理由と未完了状態を記録
                    Agent-->>User: 失敗理由を報告して停止
                    Note over Agent,User: 自動連続実行停止<br/>未コミットのまま次Goalへ進まない
                end
            else コミット指示なし
                Agent-->>User: 差分と次Goal継続可否を報告
                Note over Agent,User: 運用上はここで停止または確認推奨
            end
        end
    end
```

## 安全境界の承認シーケンス

以下に触れる場合、AIエージェントは自動で進めずユーザー承認を待つ。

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
    participant Agent as AIエージェント
    participant Docs as Goal / Task資料
    participant Work as 実作業

    Agent->>Docs: Goal契約・Task概要・承認ゲートを確認
    Agent->>Agent: 作業が安全境界に触れるか判定

    alt 安全境界に触れない
        Agent->>Work: 承認済みスコープ内で実行
        Work-->>Agent: 結果
        Agent->>Docs: 結果と検証を記録
    else 安全境界に触れる
        Agent->>Docs: 承認が必要な理由・影響・推奨方針を資料へ記録
        Agent-->>User: チャットで承認が必要な理由・影響・推奨方針を提示
        User->>Agent: 承認 / 却下 / 代替指示

        alt 承認
            Agent->>Docs: 承認内容を question_list / decision_list / contract に反映
            Agent->>Work: 承認範囲内で実行
            Work-->>Agent: 結果
            Agent->>Docs: 結果・検証・未解決課題を記録
        else 却下または保留
            Agent->>Docs: blocked / deferred として記録
            Agent-->>User: 停止状態と次アクションを報告
        end
    end
```

## Blocking 発生時の詳細提示シーケンス

Blocking が発生した場合、チャットでユーザーへ詳細を提示し、同時に正本資料へ記録する。

```mermaid
sequenceDiagram
    autonumber
    participant Agent as AIエージェント
    actor User as ユーザー
    participant DL as decision_list
    participant QL as question_list
    participant BL as issue_backlog
    participant Report as cycle_result / completion_report

    Agent->>DL: blocked / needs_user_decision のDecisionを記録
    Agent->>QL: Blocking質問として抽出
    Agent->>QL: 質問意図・推奨回答・停止対象を記録

    alt 横断課題または後続追跡が必要
        Agent->>BL: 課題ID・要約・状態・参照元・次アクションを記録
    else TaskまたはGoal内で閉じる
        Agent->>Report: blocked理由・未実行検証・次アクションを記録
    end

    Agent-->>User: チャットで停止理由・判断点・推奨回答を提示
    User->>Agent: 回答・承認・却下・保留

    alt 承認または回答確定
        Agent->>QL: User Confirmation=confirmed に更新
        Agent->>DL: Decision状態を反映
        Agent->>Report: 再開条件または解決結果を記録
    else 却下または保留
        Agent->>QL: pending / rejected / deferred を記録
        Agent->>BL: blocked / deferred として追跡
        Agent-->>User: 停止状態と次アクションを報告
    end
```

## 自動化されている部分

AIエージェントが自動化できる範囲:

- 既存資料、正本資料、AGENTS.md の確認
- Goal 候補の作成
- Goal 候補詳細節の作成
- 承認済み Goal の正本登録
- Goal 契約、Goal 状態、Decision List、Question List の作成
- Blocking 質問の抽出
- Blocking 理由、質問意図、推奨回答の資料化
- Cycle Plan の作成
- Task Brief、Task Decision List、Task Question List の作成
- 承認済みスコープ内の実装、調査、検証
- Completion Report の作成
- Cycle Result の作成
- Task Board、Issue Backlog、Decision Log、Artifact Index、Docs Inventory の更新
- Goal State の更新
- 明示指示がある場合の Goal 単位コミット準備

## ユーザー承認が必要な部分

ユーザー承認が必要なタイミング:

- Goal 候補を正式 Goal にする時
- approved Goal を active 化し Cycle を開始する時
- Blocking 質問がある時
- `needs_user_decision` または `blocked` の Decision がある時
- 成功条件や評価基準を変更する時
- 安全境界に触れる時
- 承認済み Goal の自動連続実行を開始する時
- Goal 単位コミットや次 Goal 継続を明示する時

## 移植時の設計ポイント

別プロジェクト用テンプレートにする場合は、次の分離を保つと運用が崩れにくい。

| 領域 | AIエージェントによる自動化 | ユーザー承認 |
| --- | --- | --- |
| Goal候補 | 作成・詳細化 | 正式化 |
| Goal状態 | 資料作成・更新 | active化、成功条件変更 |
| Decision | agent_decidable の判断 | needs_user_decision / blocked |
| Question | 抽出・推奨回答の事前入力 | confirmed 化 |
| Blocking | 理由・影響・推奨回答の提示と資料化 | 継続 / 却下 / 保留判断 |
| Task | 分解・実装・検証 | 安全境界、スコープ拡大 |
| Cycle終了 | 結果記録・正本更新 | 次Goal連続実行、コミット指示 |
| 安全境界 | 検出・停止・提案 | 実行許可 |
