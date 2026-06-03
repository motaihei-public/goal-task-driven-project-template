# GOAL-xxxx 決め事リスト 01

## メタデータ

| 項目 | 値 |
| --- | --- |
| Goal ID | GOAL-xxxx |
| 決め事リスト | 01 |
| 作成日 | {{CREATED_DATE}} |
| 状態 | draft |

## 決め事

| Decision ID | 論点 | 推奨する決定 | 理由 | 確信度 | 決定権限 | 状態 | 質問 ID |
| --- | --- | --- | --- | --- | --- | --- | --- |
| GOAL-xxxx-D001 |  |  |  | medium | agent_decidable | proposed | - |

## 決定権限の値

- `agent_decidable`
- `inferred_from_existing_policy`
- `default_recommendation`
- `needs_user_decision`
- `blocked`
- `deferred`

## 質問リストへの抽出ルール

`needs_user_decision` と `blocked` の決め事だけを質問リストへ抽出する。

抽出対象がない場合も、何を確認して Blocking 質問なしと判断したかを `goal_question_list_01.md` に記録する。
