---
name: project-status-goals
description: Goal 駆動 + Task 駆動プロジェクトの現在状況を、正本資料から報告する。ユーザーが「状況を教えて」「現在のプロジェクトの進行状況を教えて」「進捗は？」「正式化できるゴール候補はある？」などと聞いたときに使う。
---

# プロジェクト状況確認

## 概要

正本資料を読んで、プロジェクトの現在状況を報告するためのスキルです。ユーザーが広く「状況を教えて」と聞いた場合は、現在の進行状況に加えて、正式化できる GC と、まだドラフト段階の DGC も区別して含めます。

回答は簡潔にし、ユーザーが日本語なら日本語で返します。ファイルに基づく事実を優先してください。ユーザーが明示的に依頼しない限り、資料更新、Goal 正式化、Cycle active 化、実装開始は行いません。

## 基本手順

1. 状況確認の入口となる正本資料を読む。
   - `docs/project_index.md`
   - `docs/goals/goal_index.md`
   - `docs/goals/goal_candidates.md`
   - `docs/tasks/task_board.md`
   - `docs/tasks/issue_backlog.md`
2. active Goal がある場合は、その `goal_state.md` と `goal_contract.md` を読む。
3. approved だが active ではない Goal がある場合は、次アクション案に必要な範囲で `goal_state.md` と `goal_contract.md` を読む。
4. ユーザーが「状況を教えて」系の広い質問をした場合は、次を両方含める。
   - 現在のプロジェクト進捗
   - `goal_candidates.md` にある正式化可能な GC
   - まだ GC 昇格前の DGC
5. ユーザーが「正式化できるゴール候補はある？」だけを聞いた場合は GC を中心に答える。DGC は「まだ正式候補ではないもの」として分けて添える。ただし即時実行を妨げるブロッカーがあれば添える。
6. 出力形式に迷う場合は `references/status-output.md` を読む。

## 補助スナップショットスクリプト

最終回答を書く前に機械的な概要がほしい場合は、`scripts/project_status_snapshot.py` を使えます。

```powershell
python .codex/skills/project-status-goals/scripts/project_status_snapshot.py --root .
```

このスクリプトは active Goal、approved Goal、active Task、open Issue、Goal 候補を JSON で出力します。補助情報として扱い、意外な結果が出た場合は元の Markdown を直接確認してください。

## 報告ルール

- Goal ID、Task ID、Issue ID、候補 ID を具体的に書く。
- `active`, `approved`, `completed`, `proposed`, `open`, `resolved` を区別する。
- 候補については「DGC か GC か」「正式化できるか」「すぐ実行できるか」を分けて説明する。
- DGC を承認済み Goal や正式 Goal 候補として扱わない。
- ユーザー承認なしに Goal を active 化したり、成功条件を変更したりしない。
- active Goal に `cycle_result.md` がない場合、Cycle 進行中なら通常状態として扱う。
- 「おすすめ順」は、事実ベースの状況説明の後に出す。

## 口調

プロジェクト運用担当者が引き継ぎをするように、直接的で落ち着いた報告にします。必要なときだけ短い見出しと箇条書きを使います。
