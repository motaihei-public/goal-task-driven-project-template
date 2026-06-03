---
name: goal-task-project-review
description: ユーザーがプロジェクトの現状調査、レビュー、計画資料更新、Goal / Task 索引更新、判断ログ更新、成果物棚卸し、ロードマップや要件の整理を依頼したときに使う。「プロジェクトの現状を調査」「ロードマップを更新」「要件定義に反映」「運用計画を整理」「資料を棚卸しして」「今回の調査と同じ進め方で確認」などで起動する。
---

# Goal / Task プロジェクトレビュー

## 概要

Goal 駆動 + Task 駆動リポジトリで、プロジェクトレビューを繰り返し実行するためのスキルです。

目的は、リポジトリの現在状態を調べ、変更内容を理解し、高レベル計画、Goal / Task 実行記録、実装コードの境界を混ぜずに、適切な資料を更新することです。

## 対象範囲

- 対象リポジトリ: 現在の作業リポジトリ。
- Goal / Task 実行記録: `docs/goals`, `docs/tasks`, `docs/plans`, `docs/decisions`, `docs/inventory`。
- 任意の高レベル計画資料: プロジェクトに `docs/planning` がある場合だけ対象。
- 外部リポジトリ、履歴資料、調査フォルダーは、ユーザーが明示的に編集を依頼しない限り読み取り専用の参照元として扱う。

`docs/goals/`, `docs/tasks/`, `docs/plans/`, `docs/decisions/`, `docs/inventory/` は、実行記録、詳細計画、検証、成果物索引、コードレベル判断の正本として扱います。

`docs/planning/` が存在する場合は、高レベル計画の置き場として扱います。

## 手順

1. ユーザーのレビュー対象を確認する。
   - 一般的な依頼なら、現在のプロジェクト状態を調べる。
   - 外部ソースリポジトリや文書が指定されている場合は、必要が明確でない限り指定されたものだけを見る。

2. リポジトリ状態を調べる。
   - 可能なら `rg --files` を最初に使う。
   - ルートの `README.md`、存在する場合は `AGENTS.md`、関連する `docs/` 配下の資料を読む。
   - 優先して読む資料:
     - `docs/project_index.md`
     - `docs/goals/goal_index.md`
     - `docs/goals/goal_candidates.md`
     - `docs/goals/goal_candidate_history.md`
     - `docs/tasks/task_board.md`
     - `docs/tasks/issue_backlog.md`
     - `docs/plans/`
     - `docs/decisions/decision_log.md`
     - `docs/inventory/artifact_index.md`
     - `docs/inventory/docs_inventory.md`
   - `docs/planning/` が存在する場合は、計画レベル資料を更新する前に README または索引を確認する。
   - 現在のリポジトリと、参照した外部リポジトリの `git status --short --branch` を確認する。

3. 簡潔な現状サマリを作る。
   - active / draft / completed Goal を確認する。
   - DGC / GC / approved / active / completed Goal を混同していないか確認する。
   - open decision、question、issue、次に推薦する Cycle / Task を確認する。
   - Task ボードの状態と `docs/tasks/active`, `blocked`, `completed`, `deferred` の配置が一致しているか確認する。
   - 完了済み GC が `goal_candidates.md` に残っていないか、GC 履歴と DGC 採番台帳が必要に応じて更新されているか確認する。
   - 変更対象が高レベル計画、Goal / Task 実行記録、手順書、棚卸し資料、コードのどこに属するか判断する。
   - secrets、API key、外部アカウント操作、DB migration、破壊的操作などの安全境界を守る。

4. 更新対象を決める。
   - フェーズ順、マイルストーン、完了条件、要件、ソース資産整理、アーキテクチャ前提が変わる場合は計画資料を更新する。
   - 新しい正本入口や資料配置を追加した場合は、`docs/project_index.md`, `docs/inventory/docs_inventory.md`, `README.md` を更新する。
   - 実行状態に関する依頼なら、`docs/goals/`, `docs/tasks/`, `docs/plans/`, `docs/decisions/decision_log.md` を更新する。
   - 重要成果物が作成、移動、アーカイブ、廃止された場合は `docs/inventory/artifact_index.md` を更新する。

5. 計画と実行の境界を守る。
   - runtime config、`.env`、secrets、本番生成データ、外部操作成果物を計画資料へ混ぜない。
   - ユーザーが明示しない限り、外部リポジトリを変更しない。
   - 計画レビューの一部として、本番操作、Private API 操作、長時間実行ジョブを開始しない。

6. 変更ファイルと未解決判断を報告する。
   - ユーザーが日本語なら、短い日本語サマリを優先する。
   - 調査したリポジトリや資料群を明記する。
   - 現在のプロジェクトで更新したファイルを明記する。
   - ファイル変更がない場合は理由を伝える。

## 参照資料

広いレビューや定期レビューの前に、深いチェックリストが必要なら `references/review-workflow.md` を読んでください。

更新先の資料種別を迷う場合は、`references/planning-artifacts.md` を読んでください。
