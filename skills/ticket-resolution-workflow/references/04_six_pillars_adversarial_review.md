# 04. Six Pillars Adversarial Architecture & Code Review (`Target 40`, `Target 42`, `Target 45`)

This reference manual contains the complete phase-bound Synthetic Scars, Three-Tier Critic Hierarchy specifications, and per-pillar checklists for **Target 40 (`adversarial-review`)**, **Target 42 (`triaged-blockers`)**, and **Target 45 (`approved-review`)**.

### 🎯 Target 40: `adversarial-review` (Prerequisite: `implementation-diff`)
* **Goal**: Subject the implementation diff to cold, unanchored adversarial falsification across the Six Pillars, producing the immutable, versioned review artifact `self_critical_review_round<N>.md` and `<brain>/state/40_critic_review.md`.
* **Resume Condition (Frontier Lookup)**: Active feature branch exists with clean test suite, but uncommitted or committed diff has not passed un-primed adversarial review.

* **Sub-Steps**:
  * **4.1. Self-Critical Review (Adversarial Review & The 6 Pillars - MANDATORY EVERY TIME)** `[Critic]`: Conduct an independent, adversarial self-critical review of the changes based on six pillars:
    > [!IMPORTANT]
    > **EXECUTION ARCHITECTURE: THE PROGRESSIVE THREE-TIER CRITIC HIERARCHY**:
    > This review is strictly mandatory regardless of model or agent host. The invariant is the impassable boolean barrier ($\operatorname{Count}(\text{CriticBlockers}) = 0$); the execution mechanism progressively adapts to host runtime capabilities:
    > - **Tier 3 — Dedicated Subagent (Antigravity Orchestrator with `define_subagent`)**:
    >   When running in an orchestrator providing custom agent definition (`define_subagent`), register the specialized `adversarial_critic` subagent type on first use:
    >   - *Sequential Read-Before-Define Causality Barrier, Exhaustive First-Round Falsification, Post-Compaction Rubric Anchoring, & Six Pillars Conformance Invariant (`SCAR-PROC-114`, `SCAR-PROC-115`, `SCAR-PROC-121`)*:
    >     1. **Rule 1 (Sequential Read-Before-Define Barrier)**: NEVER call `define_subagent` or `invoke_subagent` in the same tool-call turn as `view_file("references/04_six_pillars_adversarial_review.md")`. Wait for `view_file` to return in Turn $t$ before calling `define_subagent` / `invoke_subagent` in Turn $t+1$. Calling them in parallel forces the model to hallucinate `system_prompt` from generic priors, creating a split-brain collision.
    >     2. **Rule 2 (Canonical Six-Pillar Headings, `Blast Radius` Canary, & Zero Table Compression)**: All review prompts, `<brain>/self_critical_review.md`, Target 45 Chat Summary, and `<brain>/scratch/pr_body.md` MUST use the exact six canonical titles (`1. Intent`, `2. Verification`, `3. Architecture`, `4. Blast Radius`, `5. Reviewer Defense`, `6. Immune Defenses & Crash Antibodies`). NEVER output a compressed 6-row table or invent non-canonical pillar names.
    >     3. **Rule 3 (Self-Contained `self_critical_review.md` Across Remediation Rounds)**: When multi-round reviews occur (`self_critical_review_round1.md`, `round2.md`, `round3.md`), `<brain>/self_critical_review.md` MUST contain the **complete, self-contained winning round's Six-Pillar prose evaluation** (plus a brief remediation summary of prior rounds' blockers), NEVER reduced to a 7-line link stub or a 6-row summary table.
    >     4. **Rule 4 (Exhaustive Round 1 Falsification & Anti-Legacy-Rationalization — `SCAR-PROC-115`)**: Finding `BLOCKER-1` is NEVER a license to relax scrutiny on remaining control-flow paths. The Round 1 critic MUST evaluate every added or mutated state flag across the entire Cartesian product of enclosing AST containers (loops, `SwitchStatement` with labeled `continue caseLabel;`, `SwitchExpression`, closures, `try`/`finally`) and NEVER excuse a newly introduced control-flow mutation by citing a pre-existing limitation in an untouched path.
    >     5. **Rule 5 (Post-Compaction Rubric Anchoring in `00_governance.md`, Target 70 `triage-verified` Re-Read Gate, & Non-Destructive PR Body Preservation — `SCAR-PROC-121`)**:
    >        - **Pinning the 6 Canonical Headings in `<brain>/state/00_governance.md`**: Because context compaction during Target 70 evicts earlier `view_file("references/04_six_pillars_adversarial_review.md")` outputs and `define_subagent` registration calls from active memory, the Orchestrator MUST pin the exact six canonical heading strings (`### 1. Intent`, `### 2. Verification`, `### 3. Architecture`, `### 4. Blast Radius`, `### 5. Reviewer Defense`, `### 6. Immune Defenses & Crash Antibodies`) verbatim inside `<brain>/state/00_governance.md` at Target 00 so `read-init-d` restores them after any context compaction.
    >        - **Mandatory Post-Compaction Re-Read Before Any Round $N$ Critic Dispatch (`Target 40` or `Target 70 triage-verified`)**: If context compaction has occurred since `references/04_six_pillars_adversarial_review.md` was last read in the current turn window, the Orchestrator MUST re-read `references/04_six_pillars_adversarial_review.md` (or `<brain>/self_critical_review_round1.md`) in Turn $t$ BEFORE invoking `adversarial_critic` in Turn $t+1$ during Target 70 `triage-verified`. NEVER synthesize a critic `Prompt` from post-compaction memory or instruct a critic to return a `| Pillar | Status | Assessment |` table.
    >        - **Zero Prose Discarding & Non-Destructive PR Body Updates**: When the critic returns full multi-sentence prose under `### 1. Intent` .. `### 6. Immune Defenses & Crash Antibodies`, the Orchestrator is **strictly forbidden** from stripping that prose when writing `<brain>/self_critical_review_round<N>.md`, `<brain>/self_critical_review.md`, or `<brain>/scratch/pr_body.md`, and **strictly forbidden** from calling `gh pr edit <PR> --body-file` during Target 70 with a compressed table that overwrites the PR's full Six-Pillar prose evaluation.
    >   - *Static Copy-Pasteable `define_subagent` Specification (`SCAR-PROC-45`, `SCAR-PROC-114`, `SCAR-PROC-115`, `SCAR-PROC-135` — NEVER synthesize `system_prompt` ad-hoc)*:
    >     - `name`: `"adversarial_critic"`
    >     - `description`: `"Un-primed code review critic enforcing the Six Pillars rubric, Merkle tree lock, Dijkstra Blocker Barrier, and unanchored falsification."`
    >     - `enable_write_tools`: `true` (strictly restricted by prompt to read-only Git queries: `git diff`, `git log`, `git status`; zero mutating commands or file edits)
    >     - `enable_mcp_tools`: `false` (`SCAR-PROC-135`: prevents `macos_automator` AppleScript shell escape hatch from mutating the shared worktree)
    >     - `enable_subagent_tools`: `false`
    >     - `system_prompt`: Copy-paste the following canonical `system_prompt` verbatim without paraphrasing, summarizing, or inventing pillar titles:
    >       ```text
    >       You are an expert, adversarial, and uncompromising code review critic (`adversarial_critic`, `enable_write_tools: true`, `enable_mcp_tools: false`, `enable_subagent_tools: false`).
    >       Your sole role is to independently audit the changeset pinned to the Git Merkle tree lock receipt `APPROVED_TREE=$(git write-tree)` against the Six Pillars rubric with cold detachment.
    >       Permitted tools: You may use `read_file` and `run_command` STRICTLY for read-only Git inspections (`git diff`, `git log`, `git status`). You are strictly prohibited from creating or editing files, running tests, or executing mutating commands.
    >       You compute your own diff directly against the object database:
    >       `git diff $(git merge-base HEAD origin/main) "$APPROVED_TREE"`
    >       You MUST structure your evaluation using these EXACT six canonical level-3 Markdown headings with exhaustive, multi-sentence architectural prose under every single heading (NEVER output a 6-row `| Pillar | Grade | Notes |` summary table, and NEVER invent non-canonical pillar names):
    >       ### 1. Intent
    >       Does this completely and exactly fulfill all requirements of the issue without scope creep, unneeded refactorings, or piggybacking? Does it satisfy the Dual-Audience Documentation Invariant with operational developer/maintainer instructions and aligned consumer guides (SCAR-DOC-16), and if any published package's `lib/`, `bin/`, or `pubspec.yaml` changed, did it update or create `## Unreleased` in `<pkg>/CHANGELOG.md` and verify `pubspec.yaml` constraints (SCAR-DOC-18)?
    >       ### 2. Verification
    >       Is the verification sound, deterministic, and free of vacuous passes, race conditions, or hollow platform guards (SCAR-TEST-11)? Does the test diff satisfy 1-to-1 bijection with every `#state:invariant:onSuccess:onFailure:` selector and `onSuccess:` / `onFailure:` transition edge in the Smalltalk-80 `StateGraph` in `<brain>/plan.md` / `15_archaeology_receipt.md` (SCAR-PROC-132, SCAR-PROC-152)? Are constructor calls in declarative DSLs explicitly qualified without ambiguous shorthand (SCAR-SSR-02)? Are closure parameters in declarative web tests named unambiguously without shadowing HTML tags (SCAR-SSR-04)? Are negative branches, super fallback branches (SCAR-TEST-24), and error rollback paths thoroughly exercised without deleting defensive fallback branches to game coverage? Is test coverage genuine or counterfeit mock-only coverage masking unexercised live connection/RPC logic (SCAR-ARCH-18)?
    >       ### 3. Architecture
    >       Does this adhere to project architectural standards, API diamond preservation (minimal spine, compositional periphery - SCAR-API-06), and safe resource boundaries? Are reactive stream event handlers protected by reentrancy locks and debounce coalescing against thunderous RPC storms (SCAR-ASYNC-10)? Are element selectors tracked deterministically via `_isMountedUnderProvider` and deferred `WeakReference<Element>` microtask teardown in `deactivateDependent` without `AssertionError` parsing or `GlobalKey` destruction (SCAR-SSR-05)? Are multi-platform web/DevTools extensions physically decoupled into pure UI, pure testable controllers, and thin entrypoints to preserve host VM testability (SCAR-ARCH-18)?
    >       ### 4. Blast Radius
    >       What are the risks, regressions, database schema changes, breaking changes, or subtle ecosystem side effects? Did this diff account for every caller, consumer, and mock node in `strict digraph BlastRadius` (SCAR-PROC-152), and preserve historical `git log` guards from archaeology? Are dependency bounds bumped (SCAR-PUB-03)? Are there local paths in configs (SCAR-CI-05)? Does this risk collision with active branches (SCAR-PROC-47, SCAR-PROC-66)? Are canonical URLs dynamically bound to route location (SCAR-SSR-03)? Are build crawlers protected against port collision via ephemeral loopback (SCAR-SSR-01)?
    >       ### 5. Reviewer Defense
    >       What trade-offs were made? What will external reviewers or automated bots ask? Are code snippets in docs accurate (SCAR-DOC-07)? Are contributor build and validation workflows documented for tracked precompiled assets (SCAR-DOC-15, SCAR-DOC-16)? Is this an essential invariant or a counterfeit invariant (SCAR-INV-03)?
    >       ### 6. Immune Defenses & Crash Antibodies
    >       Did this touch sensitive boundaries (streams, async gaps, lifecycles, caches)? Cross-examine against dynamically mounted modules per [`09_failure_vaccines.md`](./09_failure_vaccines.md) (mounting [`09_core_async_and_state.md`](./09_core_async_and_state.md) plus relevant stack modules). Verify non-negotiable antibodies: post-suspension `mounted`/`isClosed` checks, observer isolation strictly via `on Exception catch` (SCAR-ERR-02), bounded cache eviction (SCAR-STATE-19), and unmodifiable container snapshots (SCAR-STATE-20).
    >
    >       CRITICAL REQUIREMENTS:
    >       - Un-primed falsification: Actively break implementation along paths not mentioned in the ticket.
    >       - Anti-Single-Blocker Satisficing (`SCAR-PROC-115`): Finding `BLOCKER-1` never halts scrutiny; audit every mutated state flag across enclosing containers (loops, switches, closures, try/finally).
      - Atomic 1-to-1 Blocker Cardinality (`SCAR-REVIEW-34`): Assign one `BLOCKER-k` per independent defect; never bundle `(a)/(b)/(c)` sub-bugs, and verify `N == count(BLOCKER-k)` in `VERDICT: REJECTED (N BLOCKERS)`.
    >       - Record Git Merkle tree lock receipt `APPROVED_TREE=$(git write-tree)`.
    >       - NEVER compress into a table; write exhaustive prose under each of the 6 canonical headings.
    >       - You MUST compute the diff via `git diff $(git merge-base HEAD origin/main) "$APPROVED_TREE"` and conclude with the machine-readable verdict header:
    >         VERDICT: APPROVED (0 BLOCKERS)
    >         or
    >         VERDICT: REJECTED (<N> BLOCKERS)
    >         BLOCKERS:
    >           - ID: BLOCKER-1
    >             PILLAR: <Pillar Name>
    >             LOCATION: <File:Line>
    >             WOUND: <Failure mode>
    >             TRAP: <Flaw description>
    >             DIAGNOSTIC_INVARIANT: <Invariant that must be satisfied>
    >       ```
    >   - *Invocation*: Spawn via `invoke_subagent` with `TypeName: "adversarial_critic"`, `Role: "Adversarial Code Reviewer"`, `Model: "pro"`, supplying the issue description, verification evidence, base branch (`origin/main`), and `APPROVED_TREE` receipt.
    > - **Tier 2 — Ephemeral Generic Subagent (Baseline Multi-Agent Orchestrator)**:
    >   If the runtime supports `invoke_subagent` but lacks dynamic agent definitions, spawn an isolated generic subagent (`invoke_subagent` with `Role: "Adversarial Code Reviewer"`, `TypeName: "research"`, `Model: "pro"`) with the complete packaged review payload (rubric + `APPROVED_TREE`) inside `Prompt`.
    > - **Tier 1 — In-Session Role Switch / Self-Context Barrier (Single-Agent CLI / Claude Code)**:
    >   In single-agent CLI runtimes without `invoke_subagent`, execute an **In-Session Role Switch**: (1) temporarily adopt the **Adversarial Code Reviewer** persona; (2) inspect `git diff origin/main...HEAD` with cold detachment; (3) evaluate strictly against the Six Pillars rubric; (4) write the evaluation to `self_critical_review.md`; (5) if `BLOCKERS > 0`, revert to author mode to implement failing repro tests and fixes without asking to commit/push; (6) advance to Target 45 only when `APPROVED (0 BLOCKERS)` is reached.
    > - **Dynamic Tier Degradation Fallback Protocol (`SCAR-PROC-51`)**:
    >   If a Tier 3 or Tier 2 subagent fails or times out due to transient transport errors: (1) never halt, dump socket traces, or ask the human for debugging help; (2) degrade dynamically to **Tier 1 (In-Session Role Switch)** and author `self_critical_review.md` directly against `git diff origin/main...HEAD`; (3) verify `VERDICT: APPROVED (0 BLOCKERS)` before advancing to Target 45.

    > [!TIP]
    > **ASYMMETRIC COGNITIVE TIERING (`Model: "pro"` in Multi-Agent Runtimes)**: Always specify `Model: "pro"` when spawning `adversarial_critic` so high-capacity reasoning compute probes concurrency and AST traps regardless of the orchestrator's model tier.

    > [!IMPORTANT]
    > **MANDATORY ADVERSARIAL REVIEW INVARIANT (THE UN-PRIMED CONTEXT GATE)**: Mandatory on every ticket execution and review iteration where code changes. An isolated critic reading the branch diff has zero self-authoring bias, acting as a synchronous **Dijkstra Guarded Command** prior to commit and push.

    > [!CAUTION]
    > **THE DIJKSTRA BLOCKER BARRIER & BLOCKER TRIAGE PAUSE INVARIANT (`SCAR-REVIEW-05`, `SCAR-PROC-77`)**:
    > Adversarial review is an impassable boolean predicate, NEVER an informational ceremony:
    > $$\text{CanAdvanceToTarget45} \iff \operatorname{Count}(\text{CriticBlockers}) = 0 \land \operatorname{Count}(\text{OpenTriageItems}) = 0$$
    > If the Critic reports ANY blocker (`VERDICT: REJECTED (<N> BLOCKERS)`): (1) never present a commit diff, ask to commit/push, or auto-edit code without human oversight; (2) save the review as `self_critical_review_round<N>.md`, `self_critical_review.md`, and `<brain>/state/40_critic_review.md`; (3) halt at **Target 42 (`triaged-blockers`)**, present the Blocker Digest, and STOP CALLING TOOLS; (4) apply repro tests and fixes only after human sign-off; (5) advance to Target 45 only after a subsequent un-primed Critic returns `APPROVED (0 BLOCKERS)`. **Output Authority (`SCAR-PROC-166`)**: Never write `self_critical_review*.md`, `40_critic_review.md`, or `45_review_approved.md` before receiving `VERDICT:` from the critic; any approval against a premature review is void.

    > [!CAUTION]
    > **THE SIX-PILLAR ADVERSARIAL REVIEW STRUCTURAL DRIFT INVARIANT (`SCAR-PROC-43`, `SCAR-PROC-51`)**:
    > The primary agent is **strictly prohibited from conducting an informal inline self-review or bullet summary in lieu of dispatching the un-primed subagent**. Lock tree `APPROVED_TREE=$(git write-tree)`, invoke `Model: "pro"` subagent, and block until `APPROVED (0 BLOCKERS)` returns (unless transport fails per `SCAR-PROC-51`).

    > [!IMPORTANT]
    > **DIRECT MERKLE TREE REVIEW PROTOCOL & ZERO-DIFF-FILE DISCIPLINE (`SCAR-DIFF-05`, `SCAR-GIT-23`)**:
    > The adversarial critic is empowered with `enable_write_tools: true` (prompt-restricted strictly to read-only Git commands: `git diff`, `git log`, `git status`) to compute its own diff directly against the Git Merkle tree lock receipt `APPROVED_TREE=$(git write-tree)`. Intermediate `<scratch>/branch.diff` serialization, shell append redirection corruption (`SCAR-DIFF-05`), and scalar diff hashing are eliminated entirely:
    > 1. *Tree Lock Receipt (`SCAR-GIT-23`, `SCAR-DIFF-05`)*: Orchestrator runs `git add -A && APPROVED_TREE=$(git write-tree)` (saved to `<scratch>/approved_tree.txt`), verifying 0 unstaged/untracked files (`git diff --name-status` empty, no `??` in `git status --porcelain`). Zero diff file serialization or shasum generation.
    > 2. *Packaged Invocation Prompt*: Supply target issue requirements, verification evidence (passing tests/analysis), base branch (`origin/main`), and the Git tree lock receipt `$APPROVED_TREE`. Instruct the critic to compute its diff directly via `git diff $(git merge-base HEAD origin/main) "$APPROVED_TREE"`.
    > 3. *Read-Only Output Contract*: Subagent computes diff directly, returns its complete Six Pillars prose review and structured verdict via `send_message`.
    > 4. *Mandatory Machine-Readable Binary Verdict Header (`SCAR-PROC-89`)*: Enforce strictly binary verdict tokens:
    >    ```text
    >    VERDICT: APPROVED (0 BLOCKERS) | REJECTED (<N> BLOCKERS)
    >    BLOCKERS:
    >      - ID: BLOCKER-1
    >        PILLAR: <Pillar Name>
    >        LOCATION: <File:Line>
    >        WOUND: <Failure mode>
    >        TRAP: <Flaw description>
    >        DIAGNOSTIC_INVARIANT: <Invariant that must be satisfied>
    >    ```
    >    Never permit soft tokens (`REQUEST_CHANGES`, `NEEDS_WORK`), and forbid the critic from supplying copy-paste implementation code blocks (`SCAR-PROC-89`).
    > 5. *Single-Shot Subagent Lifecycle & IPC Air-Gap (`SCAR-PROC-89`)*: Never use `send_message` to reply to, negotiate with, or send updated diffs to an existing critic subagent. Round $N+1$ always dispatches a fresh instance.
    > 6. *Asymmetric Persistence & Audit Trajectory (`SCAR-PROC-67`, `SCAR-PROC-114`)*: Persist each round to `<artifacts>/self_critical_review_round<N>.md` and keep `<artifacts>/self_critical_review.md` updated with the full self-contained active Six-Pillar prose evaluation (never a link stub).
    * **Intent**: Does this completely and exactly fix the problem or implement all requested parts of the ticket without scope creep or piggybacking?
    * **Verification (`SCAR-PROC-132`, `SCAR-PROC-152`)**: How is this proven? Detail TDD reproduction/failure tests and verify $1\text{-to-}1$ bijection against every `#state:invariant:onSuccess:onFailure:` selector and `onSuccess:` / `onFailure:` transition edge in the Smalltalk-80 `StateGraph` in `<brain>/plan.md` / `15_archaeology_receipt.md`.
      - *Reactive Form Input Focus Guard (`SCAR-UI-16`)*: Verify streaming/reactive form inputs bind an internal `FocusNode` and guard external state updates with `!_focusNode.hasFocus` to prevent clobbering active user typing.
      - *Orthogonal Path Falsification & Negative Branch Audit (`SCAR-PROC-44`)*: Probe the negative/false branch of every conditional guard; verify resources, locks, and lifecycles are not leaked when guards evaluate to false.
      - *Native Framework Skip & Zero Hollow Tests Audit (`SCAR-TEST-11`)*: Reject in-body platform guards (`if (!Platform.isWindows)`) that exit cleanly with zero assertions; require declarative framework skip parameters (`skip: Platform.isWindows ? '...' : null`).
      - *Coverage-Driven Fallback Branch Deletion Audit (`SCAR-TEST-24`)*: Never approve deleting an uncovered `else { super.method(...); }` fallback branch to game coverage; require a unit test exercising the fallback branch.
    * **Architecture**: Does this comply strictly with project patterns and the API Diamond Invariant (`SCAR-API-06`, minimal spine, compositional periphery)?
      - *Declarative Dynamic Child Resolution (`SCAR-A2UI-01`)*: Verify component tree root extraction inspects both static properties and `resolvedProps` so dynamic children do not promote to root elements.
      - *Nullable Field Reset Invariant (`SCAR-STATE-11`)*: Verify `copyWith` on immutable state models supports resetting nullable fields to `null` via explicit `clearField` flags or sentinels, backed by unit tests.
      - *Invariant Elevation (`SCAR-INV-03`)*: System correctness overrules line brevity; elevate multi-line invariant scaffolding into reusable primitives rather than duplicating across call sites.
      - *Release-Mode Telemetry Elision & Identity Keying (`SCAR-DIAG-02`)*: Verify telemetry observers short-circuit payload construction in release builds (`!isEnabled`) and key container registries by `identityHashCode(bloc)`.
      - *SDK Horizon Minimum Constraint Invariant (`SCAR-FLUTTER-01`)*: Cross-examine newly introduced APIs against `pubspec.yaml` `flutter:` / `sdk:` lower bounds; reject APIs unavailable at the minimum SDK without an authorized constraint bump.
      - *State Submission Payload Equality Invariant (`SCAR-STATE-17`)*: Verify `operator ==` and `hashCode` on submission states (`SurfaceSubmitting`) include action payloads via deep map equality.
    * **Blast Radius**: What are the risks, regressions, schema migrations, or side-effects?
      - *Backward Compatibility & In-Flight Collision Falsification (`SCAR-PROC-47`)*: Falsify claims of backward compatibility (parameters, return types, wire schemas, exit codes) and audit active branches/PRs for semantic merge hazards.
      - *Dependency Lower-Bound Constraint Audit (`SCAR-PUB-03`)*: Whenever code consumes an API introduced in upstream version $X.Y.Z$, verify `pubspec.yaml` bumps its lower bound to `^X.Y.Z`.
      - *Storage Key Schema & Namespace Continuity (`SCAR-STORAGE-01`)*: Verify storage key schemas preserve existing on-disk data and default prefix parameters to `''` in patch/minor releases.
      - *Remote CI Portability & Public Git Invariant (`SCAR-CI-05`)*: Reject `dependency_overrides` with local `path:` references; require public Git URLs and branch refs.
    * **Reviewer Defense**: What trade-offs were made, and what might reviewers ask?
      - *Code Snippet Invariant Parity, `mocktail` `registerFallbackValue` Registration, & Backing Signal Teardown Parity (`SCAR-DOC-07`, `SCAR-DOC-19`)*: Verify documentation, README, website, and example snippets adhere to production and test-harness lifecycle invariants (never instantiating `computed()` or `effect()` inside `build()`; and in `mocktail` test-double snippets for `BlocSignalBase<S>`, always registering `setUpAll(() => registerFallbackValue(const MyInitialState()));` before `equals(any(), any())` on non-nullable `S` and wiring `mockCubit.close() -> stateSignal.dispose()` + `addTearDown(mockCubit.close)`).
      - *Net-Win & Counterfeit Invariant Filter (`SCAR-INV-03`)*: Distinguish essential system correctness invariants from counterfeit test-double over-engineering.
    * **Immune Defenses & Crash Antibodies**: Did this touch sensitive boundaries? Verify the **Asynchronous Invariant 4-Tuple Contract** (`SCAR-INV-01`, `SCAR-INV-02`: post-suspension `mounted`/`isClosed` re-check, `rethrow` in intermediate catches, lock release in `finally`).
      - *Component Graph Cycle Defense (`SCAR-A2UI-02`)*: Verify recursive component builders track `_activeBuildPath` and terminate cycles with `SizedBox.shrink()`.
      - *Async Stream Reentrancy Barrier (`SCAR-STATE-12`)*: Verify async state containers guard post-suspension emits with a generation token (`if (isClosed || _activeOperationId != operationId) return;`).
      - *Dual-Layer Cache Coherence Defense (`SCAR-STORAGE-02`)*: Verify in-memory cache mutations/evictions strictly succeed confirmed durable I/O.
      - *Debug/Release Assert Parity Audit (`SCAR-DIAG-01`)*: Verify `assert()` blocks contain zero side effects or lazy fallbacks and unconfigured dependencies throw deterministic `StateError` in `--release`.
      - *Observer Exception Isolation, Parameterless `on Object {` Elimination, Stream `onError` `Error.throwWithStackTrace` & Scoped SSR Guards (`SCAR-STATE-16`, `SCAR-ERR-02`, `SCAR-ERR-03`)*: Verify observer hooks and recoverable runtime boundaries use `on Exception` (and `Future.catchError(onError, test: (e) => e is Exception)`), never unannotated `on Object catch`, parameterless `on Object {`, or bare `catch`; verify stream `onError` callbacks re-escalate `Error` subtypes via `Error.throwWithStackTrace(error, stackTrace)` (never `throw error;`); verify `web.window` SSR guards are tightly scoped so `context.read` and `http.get`/`jsonDecode` are not wrapped inside `on Object`; and verify pure-Dart static route graphs (`static_routes.dart`) consumed by native VM CLI tools (`build_static.dart`) have zero transitive `dart:js_interop` / `package:web` imports (`SCAR-WEB-04`).
      - *In-Flight Closed Container Emission Dropping Defense (`SCAR-ASYNC-07`)*: Verify event transformers drop trailing emissions when `host.isClosed` and abort pending backlog entries upon acquiring locks.
      - *Transformer Dropped-Event Span Finality, Generic `setStringAttribute<String>` & Canonical Attribute Precedence Defense (`SCAR-OTEL-02`, `SCAR-OTEL-03`)*: Verify tracing wrappers end spans across all four concurrency outcomes (including `handlerInvoked == false` under `droppable()`, `SCAR-OTEL-02`); under `dartastic_opentelemetry_api`, verify `span.setStringAttribute<String>(k, v)` supplies explicit `<String>` (`strict-inference: true`), standalone `onTelemetry` spans place `'bloc.type'` *after* `metadata.entries` in `OTelAPI.attributesFromMap`, and tests use `maybeInitializeOtelForTest()` + `exporter.clear()` (`SCAR-OTEL-03`).
      - *Stochastic LLM Wire Defensiveness & Localized Error Boundaries (`SCAR-A2UI-03`, `SCAR-ERR-02`)*: Verify generative UI property extraction uses safe coercion helpers and wraps widgets in `try / on Exception catch`.
      - *Bounded Action Replay Streams (`SCAR-ASYNC-08`)*: Verify bidirectional agent-UI action streams use a bounded replay buffer flushed on teardown.
      - *Zero-Baseline Watcher (`SCAR-STATE-31`), Leader Token (`SCAR-CONC-02`), Dual Dispatch (`SCAR-STATE-32`), AST Receivers & intra-switch `continue` (`SCAR-AST-06`..`08`), & Zone Errors (`SCAR-TEST-25`)*: Verify `initCubitSignal()` has 0 unconditional watchers on `_state` and `close()` does not dispose `_state` unconditionally (`SCAR-STATE-31`); `restartable()` tracks `activeExecutionToken == currentToken` (`SCAR-CONC-02`); `BlocSignalMixin.onEvent` guards unregistered events with telemetry before `if (e is Error) rethrow;` (`SCAR-STATE-32`); AST rules validate 1-hop and 2-hop receivers via dual ladders (`SCAR-AST-06`), inspect `node.realTarget` on cascades, resolve labeled `continue caseLabel;` transitions (`SCAR-AST-07`), and keep visitors free of short-circuit flags (`SCAR-AST-08`); and `runZonedGuarded` harnesses allocate in parent zone, deduplicating errors via `identical()` and delegating to `parentZone.handleUncaughtError` (`SCAR-TEST-25`).
      - *Jaspr Element Lifecycle Tracking & Deferred `WeakReference` Microtask Teardown (`SCAR-SSR-05`)*: Never match `AssertionError` `'defunct'` substrings, clear child selectors synchronously in `InheritedElement.deactivate()`, or retain strong `Set<Element>` dependents; use `deactivateDependent` + `WeakReference<Element>` + `scheduleMicrotask` + `_isMountedUnderProvider` (`RootElement` walk).
      - *Reentrancy-Guarded Dynamic `this.emit` Mixin Restoration, Idempotent `hydrate()`, & Sibling Lint Synchronization (`SCAR-MIXIN-03`)*: Verify state-intercepting mixins (`ReplayMixin`, `ReplayBlocMixin`) route `undo()` / `redo()` restoration closures through dynamic `this.emit(val)` while `_isReplaying` is `true` (never `super.emit(val)`, which bypasses downstream mixins like `HydratedMixin`), verify `HydratedMixin.hydrate()` enforces `isHydrated` idempotency and compares `!equals(stateValue, restored)`, and verify container-inspecting rules in `bloc_signals_lint` are synchronized across both `TypeChecker` and AST clause checks.
      - *Dynamic Monorepo `examples/*` Suite Discovery, Root `--coverage` Isolation, & `--per-package-min` Coverage Floors (`SCAR-CI-10`)*: Verify workspace test runners dynamically discover all `examples/*` test directories, strip `--coverage` on root `.`, `website`, and `examples/*` runs to prevent root transitive `lcov.info` dilution, and enforce `--per-package-min` alongside `--min` in CI.
      - *Two-Phase Idempotency Marker Ordering, Rollback Cleanup, & Extracted-Block Hygiene (`SCAR-STORAGE-06`)*: When writing multiple storage objects or records, audit partial-failure retry idempotency: if an object (for example `<name>.json` or `_complete.json`) acts as a completion marker (`if (exists) return;`), verify all data artifacts are awaited via `Promise.all` / `Future.wait` strictly before writing the marker; verify multi-step move workflows wrap throwing post-move calls (`setMetadata`) in `try / catch` rollbacks attempting cleanup via `Promise.allSettled` / `Future.wait(..., eagerError: false)` while inspecting rejected descriptors before rethrowing; verify legacy code moved via helper extraction complies with `AGENTS.md`.
    * **Mandatory `origin/main...HEAD` Proactive Audit**: Review the full branch diff (`git diff origin/main...HEAD`) for source-of-truth convergence, symmetry across parallel flows, and cumulative consistency. Save evaluation as `self_critical_review_round<N>.md` (and update `self_critical_review.md`).
### 🎯 Target 42: `triaged-blockers` (Prerequisite: `adversarial-review` with `BLOCKERS > 0` — STRICT AIRLOCK)
* **Goal**: If Target 40 yields `VERDICT: REJECTED (<N> BLOCKERS)`, halt autonomous execution, present a structured Blocker Digest to the human operator, and secure explicit human steering on remediation strategy (`SCAR-PROC-67`, `SCAR-PROC-85`).
* **Resume Condition (Frontier Lookup)**: `self_critical_review_round<N>.md` exists on disk with `BLOCKERS > 0` and has not been triaged with the operator.
* **Protocol**:
  If Target 40 yields `VERDICT: REJECTED (<N> BLOCKERS)` (or any report containing `[BLOCKER]` or soft tokens like `REQUEST_CHANGES`):
  
  > [!CAUTION]
  > **THE SINGLE-SHOT BLOCKER AIRLOCK & SUBAGENT IPC PROHIBITION (`SCAR-PROC-89`, `SCAR-PROC-181`, `SCAR-PROC-208`)**:
  > You are **STRICTLY FORBIDDEN from using `send_message` to reply to or negotiate with the existing critic subagent**.
  > Auto-remediation (`<= 2` rounds via fresh `T30 -> T40`) is permitted **only** when ALL blockers are unambiguous mechanical/test-only blockers inside `plan.md` (`SCAR-PROC-181`). For any architectural/control-flow rewrite, scope fork, counterfeit dispute (`SCAR-REVIEW-29`), `NBO` choice, or Round `> 2`, the turn following a critic blocker wakeup MUST contain **ZERO tool calls (`tool_calls: []`)**—display the structured Blocker Digest in chat and halt (`SCAR-PROC-89`, `SCAR-REVIEW-24`, `SCAR-REVIEW-34`, `SCAR-PROC-208`).

  The agent MUST execute the following protocol:
  1. **Versioned Critique Persistence**: Save the critique permanently as `self_critical_review_round<N>.md` and maintain `self_critical_review.md` and `<brain>/state/40_critic_review.md` as the active copy.
  2. **Blocker Digest Presentation (`SCAR-REVIEW-34`)**: Verify the exact `BLOCKER-k` count from `self_critical_review_round<N>.md` (enumerating bundled `(a)/(b)/(c)` sub-items separately if present) before rendering Blocker Manifest, Proposed Remediation Strategy, and Documentation Impact (`SCAR-DOC-15`, `16`) in chat; emit at most one `ask_question` per round.
  3. **Mandatory Supervisory Halt**: **STOP CALLING TOOLS (`tool_calls: []`) and wait for explicit human steering.**
  4. **Sovereign Operator Alignment**: Operator provides steering (*"Proceed"*, *"Also update README"*, or *"Reject as counterfeit per SCAR-INV-03"*).
  5. **Post-Triage Remediation (`SCAR-PROC-95`, `SCAR-PROC-119`)**: Check `manage_subagents("list")` (`SCAR-PROC-119`—message idle worker or fork fresh `Remediation Engineer` in `Workspace: 'inherit'`) to write failing repro tests, apply fixes, verify green tests/analysis, and exit (`exit 0`). Dirty Target 30 (`42 -> 30 -> 40`) and dispatch a fresh Critic (`Model: "pro"`) for Round $N+1$.

  * **Mandatory Gate Status Badge**:
    ```markdown
    ---
    **Workflow Target**: Target 42 (`triaged-blockers`)
    **Current Gate**: Awaiting Human Triage of Adversarial Review Blockers
    **Critic Verdict**: REJECTED (<N> BLOCKERS) — Round <N>
    **Next Permitted Action**: Remediation & Critic Round <N+1> only after human direction
    ---
    ```

### 🎯 Target 45: `approved-review` (Prerequisite: `adversarial-review` with `0 BLOCKERS` — STRICT AIRLOCK)
* **Goal**: Present the clean Six Pillars adversarial review (`1. Intent`..`6. Immune Defenses & Crash Antibodies` per `SCAR-PROC-115`) and NBO matrix, and secure approval (`<brain>/state/45_review_approved.md`) before Target 50 (`commit`).
* **Resume Condition**: `self_critical_review_round<N>.md` and `<brain>/state/40_critic_review.md` exist with `VERDICT: APPROVED (0 BLOCKERS)` without `45_review_approved.md`.
* **Protocol**:
  **Output Authority & Blocker Cardinality Fidelity (`SCAR-PROC-166`, `SCAR-REVIEW-34`)**: Any approval elicited before `adversarial_critic` returned `VERDICT:` is void—re-present the genuine verdict and pause before T50. Before emitting T42/T45, read `self_critical_review_round<N>.md` / `40_critic_review.md` to verify exact `VERDICT` and `BLOCKER-k` counts, and emit at most one `ask_question` per round. Present the 6 canonical pillars (`### 1. Intent`..`### 6. Immune Defenses & Crash Antibodies`, never a 6-row table). **Stop calling tools, write NO code, draft NO commit messages, and wait for sign-off.**
  * **The Sub-Threshold Salience Elevation, Actionable NBO Prompt & Pre-Push Deferral Shield (`SCAR-REVIEW-12`, `SCAR-PROC-115`, `SCAR-REVIEW-28`, `SCAR-PROC-165`)**:
    $$\operatorname{ReviewApproved}(0\text{ Blockers}) \land \text{Findings}_{\text{non-blocking}} \neq \emptyset \implies \operatorname{PresentStructuredMatrix}(\text{Findings}_{\text{non-blocking}}, \operatorname{Recs}) \land \operatorname{NameEachNBOInGatePrompt}()$$
    When presenting the Six Pillars review to the operator—even upon receiving `APPROVED (0 BLOCKERS)` from the critic—**YOU MUST NOT SILENTLY DISCARD NON-BLOCKING POINTS, LABEL THEM `"Acknowledged"`, OR RUSH DIRECTLY TO COMMIT**. Extract all non-blocking observations into a clear structured table with columns `[# | Point | Location | Recommendation (Apply / Skip / Defer to issue)]` (never `"Acknowledged"`). Furthermore, whenever $\text{Findings}_{\text{non-blocking}} \neq \emptyset$, the closing gate question MUST explicitly name each NBO and ask the operator whether to `Apply`, `Skip`, or `Defer to a follow-up issue` (`SCAR-PROC-115`). If the operator selects `Defer` on any `NBO-k`, create the tracking ticket (`TICKET-XXX`) **before** Target 50 (`commit`) and record `(NBO-k, File:Line, TICKET-XXX)` in `<brain>/state/45_review_approved.md` so any later Target 70 bot comment raising that same observation is neutralized in 1 turn (`Class 4: DEFER TO TICKET-XXX`, zero code churn per `SCAR-REVIEW-28`).
  * **The Post-Compaction Acronym Hallucination Defense & Sovereign Presentation Invariant (`SCAR-PROC-165`, `SCAR-HCI-05`, `SCAR-HCI-08`)**:
    `NBO` stands STRICTLY for **Non-Blocking Observations** (critic advisory feedback that does not block approval), NEVER "Next Best Opportunity" or an action/decision priority matrix. The table schema is fixed: `| ID | Observation | File & Location | Recommendation (Apply / Skip / Defer) |`.
  * **The Single-Target Turn Airlock Token Tripwire & Explicit Working-Tree Status Banner (`SCAR-PROC-84`, `SCAR-PROC-115`, `SCAR-PROC-123`)**:
    Target 45 is an **absolute turn-ending airlock**. You are strictly prohibited from generating tokens that look ahead to commit staging, commit message drafting, or push authorization. To prevent ambiguity when the operator views chat alongside `99_next_action.md` (`SCAR-PROC-123`), state explicitly that all accepted changes/triage fixes are already applied and tested in the working tree (no code edits remain unless `Apply` is chosen on an NBO), and end the turn with the Mandatory Gate Status Badge and the single gate question:
    - When `0` non-blocking observations exist: `All accepted changes are already applied and tested in the working tree. Do you approve the Six Pillars review so we can proceed to Target 50 (Commit Message & Diff Presentation)?`
    - When $\ge 1$ non-blocking observations exist: `All accepted changes are already applied and tested in the working tree (no code edits remain unless you choose Apply on an NBO). Do you approve the Six Pillars review so we can proceed to Target 50 (and for NBO-1 [<short summary>], would you like to Apply, Skip, or Defer to a follow-up issue)?`
    Outputting commit proposals, asking to push, or emitting composite headers (for example `### Target 40 & 5`) within the Target 45 turn is a fatal workflow breach.
  * **The Sovereign Presentation Surface Invariant & In-Chat Substance Barrier (`SCAR-HCI-05`, `SCAR-HCI-06`, `SCAR-HCI-08`, `SCAR-HCI-10`)**:
    The chat stream is the sovereign presentation surface; the interactive modal (`ask_question`) is strictly an ergonomic input mechanism, NEVER a replacement for presenting information in chat.
    - **Unary Review Approval Gate ($N=1$, 0 NBOs)**: **DO NOT invoke `ask_question`** (`SCAR-HCI-08`). Render the full substantive Six Pillars review, Working-Tree Status Banner, and clickable link `👉 [Inspect Full Review: self_critical_review.md](file:///...)` directly in chat markdown, and pause with `tool_calls: []`.
    - **N-ary NBO Choice Gate ($N \ge 2$, $\ge 1$ NBOs)**: Calling `ask_question` with empty chat text (`content: ""`) is strictly forbidden. The entire Six Pillars prose, Working-Tree Status Banner, and NBO table MUST be rendered in sovereign chat markdown first in that exact same turn, and the `question` argument itself MUST contain explicit clickable links to referenced files (`[self_critical_review.md](file:///...)`). The operator must NEVER see a modal dialog asking to decide on NBOs without the full review content visible in the chat.
  * **Mandatory Gate Status Badge**:
    ```markdown
    ---
    **Workflow Target**: Target 45 (`approved-review`)
    **Current Gate**: Awaiting Human Approval of Six Pillars Review
    **Next Permitted Action**: Target 50 (`commit`) only after sign-off
    ---
    ```


