# 状況報告の出力形式

## 広い「状況を教えて」への回答

ユーザーが現在のプロジェクト状況、進捗、「状況を教えて」などを聞いた場合は、次の構成を使います。

1. **現状サマリ**
   - active Goal の件数と ID / 名称
   - active Task の件数と ID / 名称 / 状態
   - approved だが active ではない Goal
   - 正式化できる GC と、まだ構想段階の DGC
   - 必要に応じて completed Goal / Task の件数
   - open Issue の件数

2. **進行中**
   - active Goal ごとに、`goal_state.md` から現在状態を要約する。
   - 直近観測や検証時刻が記録されている場合は含める。
   - Goal state にある次アクションを含める。

3. **次に動かせるもの**
   - 明示的な Cycle 開始待ちの approved Goal を挙げる。
   - 承認ゲートや依存関係があれば添える。

4. **正式化できる GC / まだドラフトの DGC**
   - `docs/goals/goal_candidates.md` の GC 欄と DGC 欄を分けて確認する。
   - GC は、候補 ID、タイトル、理由、実行ブロッカーの有無を 1 文でまとめる。
   - DGC は、正式候補化の前に不足している条件、昇格禁止条件、Blocking 質問を添える。
   - 例:
     - `正式化は可能。ただし実行は <blocker> 待ち。`
     - `正式化して approved に置くのが自然。`
     - `DGC のまま詳細化し、GC 昇格は <条件> 確認後が自然。`

5. **未解決課題**
   - `issue_backlog.md` の open Issue を挙げる。
   - 記載があれば次アクションと所有者を含める。

## 候補だけを聞かれた場合

ユーザーが「正式化できるゴール候補はある？」と聞いた場合は、次の構成にします。

1. 候補があるかどうかを先に言う。
2. GC と DGC を分けて列挙する。
3. GC は正式化可否、DGC は GC 昇格可否を 1 文で添える。
4. 各候補について、実行上の注意を 1 文で添える。
5. 最後に短い推薦順を出す。

## 候補推薦の考え方

- 近い将来の運用整理は、投機的な統制強化より先に置きやすい。
- active Goal の完了経路を整える候補は優先度が高いことが多い。
- 入力データ不足で実行できない候補でも、正式化だけなら可能な場合がある。
- 将来のミスを防ぐ方針整備系の候補は、次 Goal として強い場合がある。
- DGC は、GC に昇格できる材料が揃うまで正式化候補として扱わない。

## 正本ファイル

- プロジェクト入口: `docs/project_index.md`
- 承認済み / 現在の Goal: `docs/goals/goal_index.md`
- DGC / 未承認 GC: `docs/goals/goal_candidates.md`
- 完了済み GC 履歴 / DGC 採番台帳: `docs/goals/goal_candidate_history.md`
- Task: `docs/tasks/task_board.md`
- Task 状態別資料: `docs/tasks/active/`, `docs/tasks/blocked/`, `docs/tasks/completed/`, `docs/tasks/deferred/`
- Issue: `docs/tasks/issue_backlog.md`
- Decision: `docs/decisions/decision_log.md`
- Artifact index: `docs/inventory/artifact_index.md`
