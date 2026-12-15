## 4. Clean Commit & PR Boundaries

To keep delivery pipelines and code reviews clean, fast, and unblocked:

1. **No Piggybacking**: Never combine meta-updates (such as modifying documentation guidelines, editing rules, or updating AI skill files) in the middle of an active feature or task branch.
2. **Isolation Rule**: Keep task-specific commits completely focused on the ticket solution. Deliver meta-updates on separate, independent branches or direct-to-main pushes.
3. **Commit Headers**: Always format commit headers to be **strictly 72 characters or less** in standard Conventional Commits.
4. **Defensive Runtime Guards vs. Assertions**: Avoid relying on `assert(...)` for runtime boundaries, public API parameters, or deserialization checks, as assertions are compiled away in release builds. Use defensive logic like `.clamp(min, max)` or explicit `if` guards.
5. **Eliminate Redundant `.abs()` before Squaring**: In distance and vector geometry calculations, avoid `.abs()` prior to squaring delta components ($|x|^2 \equiv x^2$).
6. **Universal Push Gate (`SCAR-PROC-31`)**: `git push` triggers pre-push hooks and remote CI pipelines. Always present exact diffs/commits and obtain explicit human operator approval before executing any `git push`, including during automated bot review remediation.
7. **Mandatory Full Six Pillars Prose in PR Description (`SCAR-PROC-114`)**: Every PR description (`<brain>/scratch/pr_body.md` and the published GitHub PR body) must include a `## Six-Pillar Self-Critical Review` section containing all **six canonical level-3 prose subsections** (`### 1. Intent`, `### 2. Verification`, `### 3. Architecture`, `### 4. Blast Radius`, `### 5. Reviewer Defense`, `### 6. Immune Defenses & Crash Antibodies`) copied from the approved `<brain>/self_critical_review.md`, providing external reviewers and bot assistants complete architectural rationale, test evidence, and risk analysis. Never compress the Six Pillars in `pr_body.md` into a 6-row `| Pillar | Grade | Notes |` Markdown table, never reduce this section to an abbreviated 1-line summary, and never substitute non-canonical pillar titles.
8. **Public Attribution & Agent Identity Protocol**:
   To ensure full transparency, open-source integrity, and clear historical auditing across all public actions on GitHub, Linear, or tracking platforms, all issues, PRs, comments, and git commits must identify the acting model on behalf of the operator:
   - **PR Descriptions & New Issues**: Append a standardized footer at the very end of the description body:
     ```markdown
     ---
     *Drafted by <model_name> on behalf of @RandalSchwartz.*
     ```
     (For issues: `*Reported by <model_name> on behalf of @RandalSchwartz.*`).
   - **Substantive PR & Issue Comments / Bot Triage Responses**: Append the attribution footer:
     ```markdown
     ---
     *Authored by <model_name> on behalf of @RandalSchwartz.*
     ```
   - **Git Commit Messages**: Include a standard Git co-author trailer in the commit body:
     ```text
     Co-authored-by: <model_name> <agent@antigravity.google.com>
     ```
   - **Model Name Grounding, NDA Codename Scrubbing & `Gemini 4 Argon` Default (`SCAR-PROC-103`)**: Use the human-readable public runtime model name (for example `Gemini 4 Argon`, `Gemini 2.5 Pro`, `Claude Sonnet 4`). When running inside Google Antigravity (`<identity>You are Antigravity...</identity>`) where the host prompt omits the marketing model string (or uses an opaque placeholder like `MODEL_PLACEHOLDER_*`), **default `<model_name>` to `Gemini 4 Argon`** (`*Drafted by Gemini 4 Argon on behalf of @RandalSchwartz.*` and `Co-authored-by: Gemini 4 Argon <agent@antigravity.google.com>`) rather than falling back to `Antigravity`. **NDA GUARD**: Substitute `Antigravity` **only** when the runtime environment explicitly exposes an unannounced internal pre-release codename under active NDA.
   - **Exclusion**: This attribution requirement applies strictly to forge platforms (GitHub, Linear, PRs, issues, commits). It is **strictly prohibited on public social media copy** (Twitter/X, LinkedIn, Bluesky, Discord, Reddit, DEV.to per `publicity-agent`).
9. **The Pure Rename & Sandwiched Commit Invariant (`SCAR-GIT-13`)**:
   Never rename and modify a file within the same commit. Because Git detects renames heuristically via content similarity, mixing renames with substantive edits causes Git to treat the file as deleted and recreated, destroying `git blame` lineage and history. Always sandwich renames across clean commits:
   - **Commit Before**: If uncommitted edits exist on the file, commit them first.
   - **Pure Rename Commit**: Execute the rename (`git mv old new`) as an isolated commit containing strictly 100% rename with zero content modifications.
   - **Commit After**: Make subsequent modifications, refactors, or import updates in separate follow-up commits.
10. **The Pre-Push PR Specification Synchronization Invariant (`SCAR-REVIEW-18`)**:
    $$t_{\text{gh pr edit}(\text{PR})} < t_{\text{git push}(\text{Commit})}$$
    Whenever an architectural redesign or triage commit removes or alters previously agreed behavior on an existing pull request, the PR description MUST be updated via `gh pr edit <PR> --body-file ...` strictly *before* executing `git push`.
    Because GitHub Actions dispatches the `synchronize` webhook within ~1.2s of receiving `git push`, remote review bot actions (such as Gemini Code Assist and Copilot) fetch the PR description via GraphQL at job start ($t_0$). Edits made after pushing arrive too late ($t_0 + 3.5\text{s}$)$, and Actions workflows do not re-run on PR description edits. If `git push` precedes `gh pr edit`, review bots evaluate the new code against the stale PR description and raise false-positive regression alarms demanding the removed behavior back.
11. **The Trunk Push CI Trigger Invariant (`SCAR-GIT-17`)**:
    In solo maintainer repositories or open-source projects without branch protection, when the operator instructs to push directly to `main` (avoiding PR ceremony for trivial documentation, skill lockfile, or metadata edits):
    $$\operatorname{DirectPushAllowed}(\texttt{main}) \iff \Big(E_{\text{local}} = \top \land \texttt{push} \in \operatorname{TriggerEvents}(\text{CI}) \land \operatorname{VerifyRunStatus}(\texttt{main}) = \top\Big)$$
    - **Local Verification**: Execute the full local test suite and static analysis; local checks must be 100% clean.
    - **CI Trigger Audit**: Verify that `.github/workflows/ci.yml` explicitly triggers on `push: branches: [main]`. If CI triggers exclusively on `pull_request`, direct trunk pushing is strictly prohibited—the changes MUST go through a pull request to guarantee remote verification.
    - **Immediate Post-Push Run Verification**: Immediately after pushing directly to `main`, execute `gh run list -b main -L 1` to monitor and confirm green exit status on trunk before concluding the turn.
12. **The Mandatory Pre-Push PR Summary Comment Invariant (`SCAR-PROC-34`)**:
    $$t_{\text{gh pr comment}(\text{TriageSummary})} \le t_{\text{git push}(\text{TriageCommit})}$$
    Whenever pushing a follow-up commit to a PR branch after initial creation (such as addressing bot feedback, fixing CI checks, or applying reviewer suggestions):
    - Present the drafted consolidated PR summary comment to the operator at the Target 50 / Target 70 push gate alongside the commit diff.
    - Post the comment to GitHub (`gh pr comment <PR> --body-file <scratch>/triage_comment.md`) before or immediately upon executing `git push`.
    - The summary must explicitly detail which comments/checks were addressed, what files were touched, and why.
    - Never omit this PR comment or push triage commits silently.
13. **The Pre-Push Landability Barrier (`SCAR-GIT-20`)**:
    $$\operatorname{PushAllowed}(B) \iff \operatorname{Mergeable}(B, \texttt{origin/main}) \equiv \texttt{CLEAN} \land \operatorname{ConflictMarkers}(\operatorname{MergeTree}(B, \texttt{origin/main})) = \emptyset$$
    Every remote push (`Target 60` initial push and `Target 70` triage remediation pushes) MUST verify branch landability against `origin/main` before executing `git push`:
    - **Existing PR Check**: Execute `gh pr view <PR> --json mergeable,mergeStateStatus` and verify `mergeable != "CONFLICTING"` and `mergeStateStatus != "DIRTY"`.
    - **New PR / Local Merge-Tree Check**: Execute `git fetch origin main && git merge-tree $(git merge-base HEAD origin/main) HEAD origin/main` and confirm zero conflict markers (`<<<<`).
    - If a conflict with `origin/main` is detected, pushing is strictly forbidden. Rebase or merge `origin/main` locally, re-verify the local test suite (`Target 40` / `triage-verified`), and re-confirm landability before pushing.
14. **Default Gate Preservation & Guarded Operator Fast-Forwards (`SCAR-PROC-112`)**:
    - By default, `Target 45 (human-review-approval)`, `Target 50 (human-commit-approval)`, `Target 60 (human-push-approval)`, and `Target 75/7b (human-landing-approval)` are distinct, mandatory pause gates (`tool_calls: []`). Never combine `commit` + `push` or `ready-to-land` + `land` unless explicitly directed by the operator.
    - **Explicit `"commit and push"` Compound Directive (`Target 50 -> Target 60`, `SCAR-PROC-112`, `SCAR-PROC-126`)**: When the operator explicitly says *"commit and push"* at `Target 45` (with `0 BLOCKERS` and `0` unaddressed observations) or `Target 50`, the Orchestrator may execute `Target 50 (commit)` and `Target 60 (push)` in a single pass **if and only if** pre-commit hygiene (`dart format --output=none --set-exit-if-changed .`, unscoped workspace `dart analyze --fatal-infos --fatal-warnings`, deterministic commit-message validation via pure top-level `pattern { action }` clauses `awk 'NR==1 && length($0) > 72 { print "FAIL header length:", length($0); exit 1 } NR==2 && length($0) != 0 { print "FAIL line 2 must be blank"; exit 1 } NR>2 && length($0) > 100 { print "FAIL body line length:", length($0); exit 1 }' <scratch>/commit_msg.txt`, Merkle tree receipt match `$(git write-tree) == $APPROVED_TREE`, and explicit file staging) succeeds with zero anomalies or hook modifications, and `schedule(DurationSeconds: 120, ...)` is armed **strictly in the next turn after `git push` returns `exit 0`** (never parallel-batched in the same tool turn as `git commit` or `git push` per `SCAR-PROC-126`). Any hook modification or tree drift immediately voids the push authorization and forces a stop at `Target 50`/`6`.
    - **Explicit `"if everything is green, go ahead and land"` Conditional Directive (`Target 70 -> Target 80`)**: When the operator explicitly issues a conditional landing pre-approval during CI/bot polling, it satisfies `human-landing-approval` **if and only if** the completed `Target 70 (ready-to-land)` audit is 100% clean (all CI checks green, $\ge 180\text{s}$ 4-bot quiescence elapsed, zero `HTTP 503`/`429` soft-skips per `SCAR-CI-07`, and `0` actionable or nitpick bot/human findings). Any bot nitpick, soft-skip, or CI anomaly immediately voids the pre-approval and forces a pause at `Target 70`.
15. **Canonical In-Repo Rule Citation Invariant — Zero `SCAR-*` Leakage in Shared Forge Artifacts (`SCAR-PROC-130`)**:
    - Never cite internal `SCAR-*` identifiers (`SCAR-PROC-*`, `SCAR-TEST-*`, `SCAR-UI-*`, etc.) in public or shared team artifacts (PR titles, PR descriptions, review comment replies, commit messages, or Linear/GitHub issues), as external collaborators do not have access to the local `Scars` registry.
    - Always cite the repository's own committed documentation (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/*.mdc`, or `.agents/skills/*/SKILL.md`) or state the technical invariant directly in self-contained software engineering prose.
16. **Native Git Merkle Tree Pinning & Two-Layer Drift Verification (`SCAR-GIT-23`)**:
    To eliminate Time-of-Check to Time-of-Use (TOCTOU) silent drift between review approval (`Target 45`) and commit execution (`Target 50`), the orchestrator pins the immutable Git Merkle tree object rather than a serialized diff text checksum:
    - **Tree Lock Capture (`Target 40`)**:
      ```bash
      git add -A
      APPROVED_TREE=$(git write-tree)
      echo "$APPROVED_TREE" > "${SCRATCH_DIR:?}/approved_tree.txt"
      ```
    - **Two-Layer Drift Verification Check (`Target 50`)**:
      Before executing `git commit`, evaluate both layers:
      1. *Layer 1 (Working Tree vs Index)*:
         ```bash
         test -z "$(git diff --name-status)"
         test -z "$(git status --porcelain | grep '^\?\?' || true)"
         ```
         If non-empty, halt immediately: unstaged modifications or rogue untracked files appeared after review. Report the exact filenames output by `git diff --name-status` and `git status --porcelain`.
      2. *Layer 2 (Staged Index vs Approved Tree)*:
         ```bash
         test "$(git write-tree)" = "$APPROVED_TREE"
         ```
         If mismatched, halt immediately: the staged index drifted from what was approved. Pinpoint the exact diverging paths via:
         ```bash
         git diff-tree --name-status "$APPROVED_TREE" "$(git write-tree)"
         ```
    - **Post-Commit Tree Lock**:
      After executing `git commit -F <scratch>/commit_msg.txt`, verify that local pre-commit hooks did not mutate the committed tree:
      ```bash
      test "$(git rev-parse HEAD^{tree})" = "$APPROVED_TREE"
      ```
      If mismatched, isolate the exact hook mutation via:
      ```bash
      git diff-tree --name-status "$APPROVED_TREE" HEAD^{tree}
      ```

#### 🩹 Synthetic Scar: Non-Contiguous Fixup Autosquash Conflict Trap (`SCAR-GIT-25`)
* **The Pathogen / Wound**: Creating a `fixup!` commit targeting the root commit of a multi-commit branch followed by `git rebase -i --autosquash origin/main` triggers synthetic merge conflicts because downstream commits touched overlapping lines, causing multi-step rebase halts.
* **The Antigen / Vulnerability Vector**: Blindly targeting root commits without checking if intervening commits modified the file.
* **The Antibody / Permanent Reflex**: Check `git log --oneline <target-commit>..HEAD -- <file>`. If intervening commits touched the modified lines, target the fixup to the specific downstream commit that established the final AST structure, or squash fixups at the branch tip.



