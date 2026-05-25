# 決定ログ

このファイルは、Goal や Task をまたぐ横断的な決定履歴です。

## 決め事

| Decision ID | 日付 | 範囲 | 決定 | 理由 | 参照元 |
| --- | --- | --- | --- | --- | --- |

## ルール

- Task 内だけで閉じる判断は Task decision list に残す。
- Goal 全体に影響する判断は Goal decision list とこの log へ反映する。
- `AGENTS.md`、評価基準、成功条件、安全境界に関わる判断は必ずここへ記録する。