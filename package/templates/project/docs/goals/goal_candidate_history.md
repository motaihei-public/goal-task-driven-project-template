# Goal 候補履歴

このファイルは、正式化、完了、中止、または候補一覧から移動した Goal 候補の履歴を管理します。

現行 GC と現行 DGC は [goal_candidates.md](goal_candidates.md) に置きます。

このファイルには、完了・中止・移動済みの GC と、一覧から外した DGC の採番履歴だけを残します。

## DGC 採番台帳

この台帳は、ドラフト Goal 候補の ID 再利用を防ぐために使います。

次の DGC 番号は、`goal_candidates.md` の現行 DGC とこの台帳に存在する最大番号 + 1 とします。

現行 DGC がすべて消化されて一覧が空になっても、番号はリセットしません。

| DGC ID | 作成日 | 最終状態 | 昇格先 / 理由 | 記録日 |
| --- | --- | --- | --- | --- |

## GC 履歴

| 候補 ID | 提案 Goal | 理由 | 推奨成功条件 | 最終状態 | 対応 Goal / メモ |
| --- | --- | --- | --- | --- | --- |

## ルール

- 完了済み GC を `goal_candidates.md` に残さない。
- GC 由来 Goal を完了する場合は、候補表行と `GC-xxxx 詳細` 節をこのファイルへ転記してから、`goal_candidates.md` から削除する。
- DGC を GC へ昇格した場合は、DGC 採番台帳へ昇格先 GC と理由を記録する。
- rejected / superseded / deferred などで DGC を一覧から外す場合も、DGC 採番台帳へ記録する。
- DGC ID と GC ID は再利用しない。
