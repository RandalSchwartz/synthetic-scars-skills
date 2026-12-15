# Synthetic Scars Reference Catalog & Routing Manifest (`09_failure_vaccines.md`)

> **Loadable Kernel Module Manifest (`modprobe.d`)**: To guarantee 100% single-fetch readability (`<= 40 KB` / `<= 750 lines`), historical scars are partitioned into stack-specific loadable kernel modules mounted dynamically based on `git diff --name-only origin/main...HEAD`.

## 🧭 Dynamic Kernel Module Routing Oracle

| Module | Mount Condition (`git diff --name-only`) | Domain & Stack Scope |
| :--- | :--- | :--- |
| [`09_core_async_and_state.md`](./09_core_async_and_state.md) & [`part_b.md`](./09_core_async_and_state_part_b.md) | **Always Mounted on Code Tickets** | Core async, concurrency, event transformers, signals, streams, state machines, undo/redo. |
| [`09_stack_dart_ast_and_analyzer.md`](./09_stack_dart_ast_and_analyzer.md) | Touches `*_lint/**`, `**/rules/**`, `analyzer`, AST visitors | AST nodes, linter quick-fixes, analyzer traversal, cascade targets, function body offsets. |
| [`09_stack_flutter_and_web_ui.md`](./09_stack_flutter_and_web_ui.md) & [`part_b.md`](./09_stack_flutter_and_web_ui_part_b.md) | Touches `*_flutter/**`, `*_jaspr/**`, `widgets/**`, UI tests | Flutter widgets, `WoltModalSheet`, UI inputs, Jaspr SSR DOM, GenUI components, accessibility. |
| [`09_stack_pub_release_and_docs.md`](./09_stack_pub_release_and_docs.md) | Touches `pubspec.yaml`, `CHANGELOG.md`, `README.md`, `doc/**` | Pub semver, CHANGELOG accumulation, docstrings, pana, toolchains, markdown formatting. |
| [`09_stack_testing_and_analysis.md`](./09_stack_testing_and_analysis.md) & [`part_b.md`](./09_stack_testing_and_analysis_part_b.md) | Touches `test/**`, mock stubs, `fakeAsync`, type tests | Test isolation, `fakeAsync`, mocks, type duck-typing, error handling (`on Exception catch`). |
| [`09_stack_git_and_workflow_proc.md`](./09_stack_git_and_workflow_proc.md), [`part_b.md`](./09_stack_git_and_workflow_proc_part_b.md), & [`part_c.md`](./09_stack_git_and_workflow_proc_part_c.md) | Touches `workflows/**`, git hooks, CI, subagent tooling | Subagent IPC, git boundaries, PR triage, worktree hygiene, review bots, Belnap ledger, Gherkin IR, DAG reachability, git-clean phase placement. |

## 📦 Dynamic Mounting Protocol

At **Target 15 (Archaeology)**, **Target 30 (Implementation)**, and **Target 40 (Adversarial Review)**:
1. Run `git diff --name-only origin/main...HEAD`.
2. Inspect changed paths against the routing table above.
3. Subagents mount `09_core_async_and_state.md` plus any relevant stack modules matching touched files.
4. In Target 90 post-mortems, append any newly earned scar to the specific matching module above.
