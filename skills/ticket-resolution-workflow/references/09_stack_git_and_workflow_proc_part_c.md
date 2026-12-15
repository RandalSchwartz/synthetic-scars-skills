# Git & Workflow Procedural Scars (Part C)

> **Modular Partition**: Continuation of [`09_stack_git_and_workflow_proc_part_b.md`](./09_stack_git_and_workflow_proc_part_b.md) (`Items 100–107`) to enforce the 40 KB single-fetch ceiling (`SCAR-PROC-99`).

### 100. Raw Subagent `transcript.jsonl` Shell-Tail Cache-Bust & Token Repetition Collapse (`SCAR-PROC-167`)
* **The Wound**: During Target 70 watchdog wakeups (`BlocSignal #418`, `Steps 153–158` and `206–211`), even though `manage_subagents(Action: "list")` already confirmed `"state": "running"` with a live `stateDetail` and advancing `lastStepTime`, the orchestrator ran `tail -n 10 .../transcript.jsonl | cut -c1-350`. Injecting raw `"No output from the command."` boilerplate into an uncached ~200k-token context (`cache_read_tokens: 0`) prior to `schedule(...)` induced two greedy token-repetition loops (`13,983` and `7,174` chars), forcing two operator check-ins (*"Looks like you broke... where are we?"*, *"are you ok?"*).
* **The Permanent Reflex**: When `manage_subagents("list")` already shows `"state": "running"` with a fresh `stateDetail` and advancing `lastStepTime`, DO NOT inspect `transcript.jsonl`. Only read `transcript.jsonl` on idle/stale (`> 90s`) workers, and extract strictly structural fields via `jq -c '{step_index, type, status, created_at}'` (or bounded `StartLine` on the final summary) so repetitive boilerplate never enters the decoding buffer.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-167}) \in \{\text{Target 15}, \text{Target 30}, \text{Target 40}, \text{Target 70}\}$

### 101. Post-`send_message` Turn-Yield Violation & Speculative `70_bot_triage.md` CI Receipt Fabrication (`SCAR-PROC-168`)
* **The Wound**: After `schedule(120s)` (`Step 67`) or `send_message` (`Step 176`, which returns `DONE` rather than `GENERIC/RUNNING`), the orchestrator failed to yield (`tool_calls: []`), prematurely locking `$APPROVED_TREE` and spawning a critic while TDD was running (`Step 69`), firing a duplicate poll 4s after `schedule(120s)` (`Step 167`), and fabricating `70_bot_triage.md` (`Test & Analyze (Ubuntu) COMPLETED SUCCESS 6m03s`, `readyToTriage: true`, `readyToLand: true`, `CLEAN`) plus `changes-*.changes` (`Target 75`) **`4m 46s` before CI actually finished** (`Step 178`).
* **The Permanent Reflex**: Every `send_message` dispatching a worker pass (`TDD`, `Archaeology`, `Triage`) MUST end the turn (`tool_calls: []`) after at most one non-conflicting `schedule` if no timer is active. Writing `70_bot_triage.md`, `40_critic_review.md`, or Target 75 state advances is physically locked until the worker's reply arrives in a subsequent turn.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-168}) \in \{\text{Target 30}, \text{Target 40}, \text{Target 70}, \text{Target 75}\}$

### 102. Target 70 CI Step-Granularity Blindness & Late-Stage `120s` Polling Cap (`SCAR-CI-17`)
* **The Wound**: Reporting bare `status: IN_PROGRESS` across an `11m 34s` `Test & Analyze (Ubuntu)` run prompted *"are you sure the ubuntu is still running?"* (`Step 175`), and escalating backoff to `180s` at ~10m (`Step 197`) created a `106s` blind window after green CI completion (`Step 200`: *"can we pretend the ubuntu passed.... and continue?"*).
* **The Permanent Reflex**: Whenever any `pendingChecks` workflow remains `IN_PROGRESS` past `120s`, the Triage Worker MUST include `gh run view <run_id> --json status,conclusion,jobs` step-level progress in chat, and Target 70 CI polling MUST cap backoff at `90s–120s` once elapsed CI exceeds `480s`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-CI-17}) \in \{\text{Target 70 (bot-quiescence)}\}$

### 103. Wedged GitHub Actions `queued` Scheduler Batch & Empty-Commit `synchronize` Re-Trigger (`SCAR-CI-18`)
* **The Wound**: All `7` PR workflows from a single push sat in `status: "queued"` with `jobs: []` past `33+` minutes while newer runs on sibling branches completed normally; run-level API calls returned four contradictory errors (`Cannot cancel a workflow run that is completed` / `409 Cannot cancel a workflow run that has not been queued yet` / `This workflow is already running` / `status: queued`).
* **The Permanent Reflex**: Inspect `gh run list -L 15` across branches to distinguish a wedged scheduler batch from a billing freeze; stop retrying run-level APIs upon hitting the orphaned-run API paradox and offer `git commit --allow-empty -m "chore(ci): Re-trigger wedged workflow runs"` (`synchronize`) rather than closing/reopening the PR.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-CI-18}) \in \{\text{Target 70 (bot-quiescence)}\}$

### 104. External Design-Asset Access Blocker Surfacing & Speculative Visual-Plan Halt (`SCAR-PROC-169`)
* **The Wound**: When a UI review references Figma frames and `get_design_context` returns file-access denial, burying the error without clickable URLs and authoring a ~730-LOC visual plan from prose forces operator nudges and visual guesswork.
* **The Permanent Reflex**: Run `whoami`, print the signed-in account and **every clickable design URL** in chat, halt speculative visual Target 20 planning, and offer clean `ASYNC_HOLD` teardown (`main`, `git branch -d`, kill idle workers, preserve `state/`, record `#ASYNC_HOLD`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-169}) \in \{\text{Target 15}, \text{Target 20}\}$

### 105. Premature Gate Promotion & Memento Desync Before Critic Verdict Receipt (`SCAR-PROC-174`)
* **The Wound**: The orchestrator emits `Target 45` (`APPROVED (0 BLOCKERS)`) prose, collects operator sign-off, writes `state/45_review_approved.md`, and dispatches an NBO polish fix *before* the active `Adversarial Code Reviewer` subagent returns its `VERDICT:`, only for the critic to return `REJECTED (3 BLOCKERS)` two minutes later, leaving stale `45_review_approved.md` in `state/`.
* **The Permanent Reflex**: Never emit `Target 45` approval prose or write `45_review_approved.md` without quoting the exact `conversationId` and `VERDICT: APPROVED` receipt from the current round's critic subagent message. Whenever `T30` is dirtied or a late `REJECTED` verdict arrives, immediately overwrite any stale `45_review_approved.md` (`Status: INVALIDATED — Reverted to Target 40`) and record a `changes-*.changes` delta chunk.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-174}) \in \{\text{Target 40}, \text{Target 42}, \text{Target 45}\}$

### 106. Remediation-Induced Regression & Unbounded Multi-Round Critic Thrashing (`SCAR-PROC-175`)
* **The Wound**: Fixing Round 1 blockers introduces 3 brand-new regressions in Round 2 (deleting a test file that already existed on `origin/main` while mistaking it for a pre-pivot artifact; adding new UI/service code without checking existing repo primitives or logging rules; leaving new branches untested), triggering a 6-round pre-push review-fix loop.
* **The Permanent Reflex**: Before deleting any file during cleanup or pivot remediation, verify `git cat-file -e origin/main:<path>` (restore to `merge-base` if it exists on `origin/main` instead of `git rm`). Any new helper added during remediation MUST pass the same repo-pattern check (`ARCH` / `DOC` / `LOG`) and consumer-app test suites as initial `Target 30` implementation, with `changes-t40-t42.changes` logging each round's blocker count.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-175}) \in \{\text{Target 30}, \text{Target 40}, \text{Target 42}\}$

### 107. Subagent Accumulation & Watchdog Timer Polling Loop (`SCAR-PROC-176`)
* **The Wound**: Across multi-round review/remediation loops, spawning fresh one-shot subagents without retiring finished ones accumulates 8–9 concurrent active subagents while looping 3-minute `schedule` watchdog timers that wake up only to call `manage_subagents(list)` and re-arm another timer.
* **The Permanent Reflex**: Once a one-shot Level-1 subagent (`Codebase Archaeologist`, `Adversarial Code Reviewer`, `TDD Engineer`) returns its final receipt and is not queued for follow-up `send_message`, retire it with `manage_subagents(Action: 'kill', ConversationIds: [id])` to keep active subagents bounded ($\le 2$). After `invoke_subagent`, end the turn (`tool_calls: []`) and rely on reactive wakeup; reserve `schedule` strictly for external remote processes (remote CI at `Target 70`, local servers).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-176}) \in \{\text{Target 30}, \text{Target 40}, \text{Target 70}\}$

### `SCAR-GIT-18` Clause 5: Pre-Land Integration Verification (Semantic Drift Barrier)
* **The Wound**: The no-rebase open-PR policy lets a branch sit behind `origin/main`. GitHub reports `MERGEABLE`/`CLEAN`, the squash-merge lands `merge(HEAD, origin/main@T_land)`, and no test suite has ever run that tree. Textually disjoint trunk commits that call a renamed symbol, consume a changed default, or share a cumulative ceiling (`SCAR-CI-08`) regress trunk, detected only by post-landing `make test`.
* **The Trap**: Treating `MERGEABLE` as proof of correctness. It certifies only $\operatorname{Conflicts}(\operatorname{Merge}(B, M)) = \emptyset$.
* **The Permanent Reflex**: At Target 80, before `gh pr merge`, `git fetch origin main` and confirm the last green full-suite CI run tested `refs/pull/<PR>/merge` against the current `origin/main` SHA. If trunk advanced and no merge queue or *"Require branches to be up to date"* protection applies, do not merge: return to Target 70, run `git merge origin/main` (forward merge commit, never rebase or force-push), push plain, and await green CI. Alternatively rehearse in a disposable worktree detached at `origin/main` with `git merge --squash <branch>` plus the full suite. Post-landing `make test` is detection only.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-GIT-18 §5}) \in \{\text{Target 75}, \text{Target 80}\}$

### 108. Sibling-Repository Reference Inspection Before Web Search (`SCAR-ARCH-24`)
* **The Wound**: When adding CI workflows, AI review pipelines, linter configurations, or build tooling to a repository whose owner maintains established sibling repositories, running generic `search_web` queries wastes turns and drifts from the owner's pinned action versions and conventions.
* **The Permanent Reflex**: At Target 15 (`archaeology-verified`) for infrastructure or CI tasks, inspect sibling repositories under the same GitHub owner (for example `RandalSchwartz/BlocSignal`) via `gh repo list` / `gh api` before falling back to `search_web`, while verifying that copied model IDs and SDK constraints are current (`SCAR-REVIEW-38`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-ARCH-24}) \in \{\text{Target 15}, \text{Target 20}\}$

### 109. Merge-Base `dart format` Rewraps Untouched Code (`SCAR-PROC-207`)
* **The Wound**: Running merge-base-scoped `dart format --set-exit-if-changed` across every branch-touched file forces subagents to reformat regions they never edited whenever `origin/main` already fails the pinned SDK's formatter, producing out-of-scope churn rejected in review.
* **The Permanent Reflex**: Format only the hunks you wrote. Before keeping a formatter change on an existing file, check `git show origin/main:<file> | dart format --stdin-name=<file> --output=none --set-exit-if-changed`; if `origin/main` already fails, revert rewraps of untouched regions and keep only your own lines (`SCAR-PROC-207`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-207}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}, \text{Target 50 (Pre-Commit)}\}$
