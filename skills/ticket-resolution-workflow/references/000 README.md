# Reference Manuals Index (`ticket-resolution-workflow`)

To satisfy the **Single-Page `SKILL.md` Hardware Ceiling (`SCAR-PROC-99`)**, the root [`SKILL.md`](../SKILL.md) contains the Depth-0 Orchestrator Makefile DAG, Session Frontier Resolution Oracle, Gatekeeper Barriers, and concise Target 00–90 execution recipes ($\le 42\text{ KB}$, $\le 750\text{ lines}$). All detailed phase-bound Synthetic Scars are modularized in this directory and loaded by Level-1 subagents as their mandatory Step 1 action:

1. [`01_intake_and_mode_b_quiescence.md`](./01_intake_and_mode_b_quiescence.md) — Target 00 (`read-init-d`) & Target 10 (`ticket-assigned`) Mode A/B Intake, Dual-Context Blocker Query, and Workspace Initiation Scars.
2. [`02_archaeology_and_planning_scars.md`](./02_archaeology_and_planning_scars.md) — Target 15/20 (`approved-plan`) Archaeology, API Symmetry, Reactive Lifecycle, and Planning Scars.
3. [`03_tdd_protocol.md`](./03_tdd_protocol.md) — Target 30 (`implementation-diff`) Red-Green-Red TDD Protocol & Test Checksum Lock, Concentric Ring Documentation (`SCAR-DOC-16`), and `SCAR-TEST-23`.
4. [`04_testing_isolation.md`](./04_testing_isolation.md) — Hermetic Test Isolation, FakeAsync, and Resource Teardown Scars.
5. [`04_six_pillars_adversarial_review.md`](./04_six_pillars_adversarial_review.md) — Target 40/42/45 (`adversarial-review`) Six Pillars Checklist, Three-Tier Critic Hierarchy, and Airlock Verification Scars.
6. [`05_local_git_hook_hygiene.md`](./05_local_git_hook_hygiene.md) — Target 50 (`commit`) Pre-Commit Formatting, Static Analysis, and Git Hook Hygiene Scars.
7. [`06_clean_commit_and_pr_boundaries.md`](./06_clean_commit_and_pr_boundaries.md) — Target 50 or Target 60 (`commit`, `push`) Atomic Staging, Commit Message, and PR Boundary Scars.
8. [`07_automated_review_triage.md`](./07_automated_review_triage.md) — Target 60, 70, 72, 75, 80, & 90 (`push`, `bot-quiescence`, `verification-proof-approved`, `ready-to-land`, `land`, `finish`) CI/Bot Triage, GraphQL Thread Resolution, and Post-Mortem Consolidation Scars.
9. [`08_multi_agent_orchestration.md`](./08_multi_agent_orchestration.md) — Depth-0 Make-Fork Subagent Architecture (`SCAR-PROC-95`), Cross-Brain Sandbox (`SCAR-TOOL-13`), and Single-Page Hardware Ceiling (`SCAR-PROC-99`).
10. [`09_failure_vaccines.md`](./09_failure_vaccines.md) — Dynamic Kernel Module Routing Oracle (`modprobe.d`) linking to stack-specific loadable modules:
    - [`09_core_async_and_state.md`](./09_core_async_and_state.md) — Core Asynchronous Concurrency, State Machines, & Reactive Primitives
    - [`09_stack_dart_ast_and_analyzer.md`](./09_stack_dart_ast_and_analyzer.md) — Dart Language, AST Visitors, Static Analysis & Linter Rules
    - [`09_stack_flutter_and_web_ui.md`](./09_stack_flutter_and_web_ui.md) — Flutter Widgets, WoltSheet, Reactive UI & Web/SSR Components
    - [`09_stack_pub_release_and_docs.md`](./09_stack_pub_release_and_docs.md) — Package Management, Toolchains, Semver & Publication Discipline
    - [`09_stack_testing_and_analysis.md`](./09_stack_testing_and_analysis.md) — Test Isolation, Mock Contracts, Failure Falsification & Adversarial Review
    - [`09_stack_git_and_workflow_proc.md`](./09_stack_git_and_workflow_proc.md) — Git Worktrees, Subagent Orchestration, PR Boundaries & Landing Gates
11. [`10_security_and_shell_merging.md`](./10_security_and_shell_merging.md) — Untrusted External Text Airlock (`SCAR-SEC-01`) and Shell Command Hygiene.
