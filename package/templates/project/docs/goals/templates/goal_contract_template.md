# GOAL-xxxx Goal 契約

## メタデータ

| 項目 | 値 |
| --- | --- |
| Goal ID | GOAL-xxxx |
| Goal 名 |  |
| 状態 | draft |
| 作成日 | {{CREATED_DATE}} |
| 承認日 |  |
| 所有者 | user |

## Goal 本文


## 成功条件

| 条件 ID | 条件 | 測定方法 | 必須値 | メモ |
| --- | --- | --- | --- | --- |
| GC-01 |  |  |  |  |

## 非対象範囲

-

## 失敗時の扱い

| 条件 | 扱い | 記録先 |
| --- | --- | --- |
| 成功条件の一部だけ満たせない | 完了制限、blocked、deferred、後続 Goal 化のいずれかを記録する | cycle_result.md / issue_backlog.md |
| 検証が失敗し修正できない | Goal を完了扱いにせず、再現条件と次アクションを記録する | cycle_result.md / completion_report.md / issue_backlog.md |

## 停止条件

-

## 承認ゲート

| ゲート ID | 発火条件 | 必要な承認 | メモ |
| --- | --- | --- | --- |
| GATE-01 | 新規依存ライブラリ追加 | user |  |
| GATE-02 | 成功条件または評価基準変更 | user |  |
| GATE-03 | secrets または外部アカウント操作 | user |  |
| GATE-04 | 破壊的変更または本番操作 | user |  |
| GATE-05 | 責務境界の重大な曖昧さ | user |  |
| GATE-06 | 外部環境、認証、ユーザー判断が不可欠 | user |  |
| GATE-07 | 成功条件が成立しない | user |  |

## 予算・上限

| 項目 | 上限 |
| --- | --- |
| 最大 Cycle 数 |  |
| 最大実行時間 |  |
| 最大成果物サイズ |  |

## 初期決定

- `goal_decision_list_01.md` を参照。

## ユーザー質問

- 必要な場合は `goal_question_list_01.md` を参照。
