# Stack Flutter & Web UI Synthetic Scars — Part B (`09_stack_flutter_and_web_ui_part_b.md`)

> **Modular Partition**: Continuation of [`09_stack_flutter_and_web_ui.md`](./09_stack_flutter_and_web_ui.md) (`Items 68+`) to preserve the 40 KB single-fetch ceiling (`SCAR-PROC-99`).

### 68. Flutter SDK Workspace `dart run` Version-Solving Trap (`SCAR-FLUTTER-04`)
* **The Wound**: Running `dart run <pkg>:<bin>` inside a Flutter workspace whose `pubspec.yaml` declares `environment.flutter` fails immediately with exit `255` (`requires the Flutter SDK, version solving failed. Flutter users should use flutter pub instead of dart pub.`).
* **The Trap**: Copy-pasting `dart run <pkg>:<bin>` from issue bodies or package READMEs into Flutter-constrained workspaces.
* **The Permanent Reflex**:
  1. Whenever `pubspec.yaml` declares `environment.flutter`, invoke `flutter pub run <pkg>:<bin>` inside the consuming Flutter package directory instead of `dart run <pkg>:<bin>`.
  2. Document `flutter pub run <pkg>:<bin>` (not `dart run <pkg>:<bin>`) in `AGENTS.md` and `README.md`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-FLUTTER-04}) \in \{\text{Target 30 (tdd-red-green)}, \text{Target 40 (adversarial-review)}\}$

### 69. Enclosing-Stack Child Double-Mount in Fallback `errorBuilder` / `loadingBuilder` (`SCAR-UI-28`)
* **The Wound**: Returning `widget.child` from an inner `errorBuilder` or `loadingBuilder` inside a `Stack` that already unconditionally mounts `widget.child` mounts the child twice, throwing `Duplicate GlobalKey detected in widget tree`.
* **The Permanent Reflex**: Return `const SizedBox.expand()` from inner fallback builders when the enclosing `Stack` owns `widget.child`, and test fallback states with a `GlobalKey`-equipped `child` (`SCAR-UI-28`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-UI-28}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 70. `DropdownMenu(enableFilter: true)` Controller-Text Rewriting Loop (`SCAR-UI-29`)
* **The Wound**: Using `DropdownMenu(enableFilter: true)` with a free-typed `TextEditingController` for long localized pickers (for example 249 countries) causes the menu to rewrite its own text and desynchronize typed input from the stored selection across focus, whitespace, clearing, and blur transitions.
* **The Permanent Reflex**: For long or localized pickers, use a read-only field backed by a searchable modal sheet/dialog rather than `DropdownMenu(enableFilter: true)`. If `2+` critic rounds find blockers in the same sync mechanism, pivot immediately before thrashing (`SCAR-UI-29`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-UI-29}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 71. Modal Route Currentness Guard on Post-Async Dismissal (`SCAR-UI-30`)
* **The Wound**: Animated modal sheets (`WoltModalSheet` / `ModalRoute`) keep elements `mounted` during their exit transition; calling `Navigator.of(modalContext).pop()` after `await` guarded only by `context.mounted` pops the underlying root route when the modal is dismissed mid-flight.
* **The Permanent Reflex**: Guard post-async modal dismissal with `modalContext.mounted && (ModalRoute.of(modalContext)?.isCurrent ?? false) && Navigator.of(modalContext).canPop()`, and add a widget test dismissing the modal while a mutation `Completer` is pending (`SCAR-UI-30`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-UI-30}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 72. Locked-Frame `markNeedsBuild()` Deferral in Flutter Signal Effects (`SCAR-FLUTTER-05`)
* **The Wound**: Calling `el.markNeedsBuild()` synchronously from a signal `effect()` when a sibling's `deactivate()` mutates state during `GlobalKey` reparenting (`[mutator, probe]`) or during `BuildOwner.buildScope()` throws `SignalEffectException` / `_debugStateLocked`, even when `schedulerPhase == SchedulerPhase.idle` if `buildOwner.debugBuilding` is `true`.
* **The Permanent Reflex**: Gate synchronous `el.markNeedsBuild()` on `SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks || (WidgetsBinding.instance.buildOwner?.debugBuilding ?? false)`; when locked, coalesce a single `addPostFrameCallback` holding `WeakReference<Element>(el)`, reset `_rebuildScheduled = false` unconditionally at callback entry, and guard `target.markNeedsBuild()` on `!_isDisposed && target != null && target.mounted` (`SCAR-FLUTTER-05`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-FLUTTER-05}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 73. Generation-Fenced Post-Frame Queues & Exception-Safe FIFO Draining (`SCAR-FLUTTER-06`)
* **The Wound**: A stale `addPostFrameCallback` closure that unconditionally clears `_postFrameDispatchScheduled` or `_pendingDispatches` before checking `token != _dispatchGeneration` silently drops newer-generation dispatches after a same-frame `bloc` swap or re-subscription; draining via copy-and-clear causes reentrant emissions to jump ahead out of FIFO order; and omitting `_pendingDispatches.clear()` in `finally` leaves entries stranded on exception.
* **The Permanent Reflex**: Capture `final token = _dispatchGeneration;` at schedule time and `return;` immediately on `token != _dispatchGeneration` without mutating queue/schedule flags; drain via `while (token == _dispatchGeneration && mounted && _isActive && !_isDetached && _pendingDispatches.isNotEmpty)` fenced by `_isDrainingPostFrameDispatches = true` and `finally { _isDrainingPostFrameDispatches = false; if (token == _dispatchGeneration) _pendingDispatches.clear(); }`; and keep the same widget type in `StatefulBuilder` slots when testing `didUpdateWidget` (`SCAR-FLUTTER-06`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-FLUTTER-06}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$
