---
name: start-next-goal
description: ユーザーが「次の作業を開始して」「次のGoalを開始して」「次の作業へ進めて」「このGoal候補を正式化して」などと依頼したときに使う。DGC / GC の確認、Goal 正式化、Cycle / Task 開始、実装、検証、正本資料更新、必要に応じたコミット準備までを扱う。
---

# 次の Goal を開始する

## 概要

プロジェクトローカルの Goal 駆動 + Task 駆動ワークフローを、「次に何をするか」の確認から、検証済み Cycle の完了まで進めるためのスキルです。

`AGENTS.md` の「Goal の active 化にはユーザー承認が必要」というルールを守り、作業結果を正本資料へ同期します。

編集前に、詳細手順として `references/goal-flow.md` を読んでください。

## 基本手順

1. 現在状態を読む。
   - `docs/goals/goal_index.md`
   - `docs/goals/goal_candidates.md`
   - 必要に応じて、直近完了 Goal の `goal_state.md` と `cycle_result.md`
   - `docs/tasks/task_board.md`
   - `docs/tasks/issue_backlog.md`
   - `docs/decisions/decision_log.md`
2. ユーザーが明示的に候補を承認していない場合は、正式化できる GC と、まだドラフト段階の DGC を分けて報告する。正式化できる候補を推薦する場合も、詳細仕様、非対象、成功条件、失敗時の扱い、Blocking 質問候補をできるだけ詰めてから承認待ちで停止する。
3. ユーザーが DGC の GC 昇格を承認した場合は、`goal_candidates.md` に GC 行と `GC-xxxx 詳細` 節を作成し、元 DGC をドラフト一覧から外し、`goal_candidate_history.md` の DGC 採番台帳へ記録する。Goal 正式化、active 化、実装は別途ユーザー指示がない限り行わない。
4. ユーザーが GC の正式化を承認した場合は、次の `GOAL-xxxx` として正式化する。
   - `goal_contract.md`, `goal_state.md`, `goal_decision_list_01.md`, `goal_question_list_01.md` を作成する。
   - Blocking 質問がない場合も、確認した資料、既存ルール、責務境界、安全境界、成功条件を記録する。
   - `goal_index.md`, `goal_candidates.md`, `decision_log.md`, `artifact_index.md`, `docs_inventory.md`, `issue_backlog.md` を更新する。
5. ユーザーの依頼が正式化だけの場合は、`approved` の未開始状態として報告して停止する。正式化だけの依頼を Cycle 開始や実装承認として扱わない。
6. ユーザーが Goal 候補の正式化に加えて「開始して」「進めて」「完了まで」などの実行を明示した場合、または既存 approved Goal の開始を明示した場合だけ、状態を `active` にし、`cycle_01/cycle_plan.md` と `docs/tasks/active/T-IMPL-xxx/` の Task 資料を作成して `task_board.md` を更新する。
7. 承認済みスコープと安全境界の範囲だけで実装・調査・資料更新を進める。
8. リポジトリ標準の検証コマンドで確認する。標準コマンドがない場合は、変更範囲に対して意味のある最小検証を実行し、その理由を記録する。
9. Cycle を閉じる。
   - Task 資料を `docs/tasks/completed/T-IMPL-xxx/` へ移動または複製する。
   - active 側の Task 資料を削除する。
   - `completion_report.md` と `cycle_result.md` を作成する。
   - 成功条件を満たした場合は Goal と Task を完了扱いにする。
   - 関連する正本索引を更新する。
10. GC 由来 Goal を completed にする場合は、`goal_candidate_history.md` への転記と `goal_candidates.md` からの削除を確認する。
11. プロジェクトに長期記録ルールがある場合は、重要な決定、発見した不具合、再現条件、アーキテクチャ変更を簡潔に記録する。
12. 単一 Goal では、コミット直前の確認まで進め、変更内容、検証結果、未解決事項、コミット候補メッセージを提示して停止する。ユーザーがコミットを依頼した場合は、`commit-with-plan` スキルに切り替える。

## 停止ルール

- ユーザーが開始、進行、完了までの実行を明示した場合、または現在の依頼が承認済み Goal の開始を明確に指示している場合を除き、Goal を active 化しない。
- `User Confirmation=pending` の Blocking 質問がある場合は停止する。
- secrets / API key、外部アカウント操作、DB schema 変更、migration、破壊的操作、新規依存、Dockerfile 作成、長時間実行、大容量成果物、`AGENTS.md` 変更、責務境界の重大な曖昧さ、外部環境・認証・ユーザー判断が不可欠、成功条件変更、成功条件不成立が必要な場合は、事前にユーザーへ確認する。
- 正式化だけの依頼では停止し、開始指示がある場合は危険または不可能な条件がない限り、開始前確認や実行前確認のためだけに停止しない。
- 実装中に新しい論点が出た場合は、Goal 範囲を広げず、decision list、issue backlog、後続 Goal 候補へ記録して進める。
- 未解決課題、制約、検証失敗は削除せず、正本資料に残す。

## コミット時の扱い

このスキルはコミット準備までは扱えます。ユーザーが「コミットして」などと依頼した場合は、`commit-with-plan` に切り替えてください。

複数 Goal を連続実行する場合は、1 Goal ごとに差分、検証結果、未解決事項、次 Goal へ進める条件を確認します。コミット実行時は原則 `1 Goal = 1 commit` に分けます。

ステージングするのは意図したファイルだけにし、無関係な未コミットファイルは触らないでください。
