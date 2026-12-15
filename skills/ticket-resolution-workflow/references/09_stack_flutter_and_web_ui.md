# Synthetic Scars: Flutter Widgets, WoltSheet, Reactive UI & Web/SSR Components (`09_stack_flutter_and_web_ui.md`)

> **Loadable Kernel Module (`modprobe.d`)**: Loaded dynamically when git diff touches matching stack paths.

### 💉 Consolidated Synthetic Scars & Crash Antibodies

### 64. Parameterless `on Object {` Elimination, Stream `onError` `Error.throwWithStackTrace` Preservation & Scoped `web.window` SSR Guards (`SCAR-ERR-03`), and Pure-Dart Static Route Decoupling for Native VM CLI Tools (`SCAR-WEB-04`)
* **The Wound**: (1) Grepping only `on Object catch` missed parameterless `} on Object {` clauses; `if (error is Error) throw error;` inside `Stream.listen(..., onError: ...)` overwrote `stackTrace`; and wrapping `context.read<DocsCubit>()` and `http.get`/`jsonDecode` inside `on Object catch (_)` SSR guards alongside `web.window` swallowed `StateError`/`TypeError` bugs (`SCAR-ERR-03`); (2) importing `DocsRegistry.allStaticRoutes` from `website/tool/build_static.dart` failed on the native Dart VM (`exit code 254`, `Error: 'JSAny' isn't a type`) because `docs_registry.dart` transitively imports `package:web` (`dart:js_interop`) (`SCAR-WEB-04`).
* **The Permanent Reflex**: (1) Audit `on Object\b|\bcatch\s*\(`, narrow recoverable runtime boundaries to `on Exception`, annotate intentional `on Object` boundaries with `// SCAR-ERR-02: Justified exception: <reason>`, re-escalate `Error` in stream `onError` callbacks via `Error.throwWithStackTrace(error, stackTrace)`, and isolate `web.window` SSR checks in a tight `try / on Object catch (_)` block (`SCAR-ERR-03`); (2) extract static route graphs shared between native VM CLI tools and web UI components into a pure-Dart leaf module (`static_routes.dart`) with zero transitive `dart:js_interop` / `package:web` imports (`SCAR-WEB-04`).


### 71. Non-Commutative Anisotropic Scaling vs. Rigid-Body Rotation ($\mathbf{S}\mathbf{R}(\theta) \neq \mathbf{R}(\theta)\mathbf{S}$), Isotropic Test-Fixture Blindness, Nested Rendition Path Escape, & Cross-Ticket Docstring Isolation (`SCAR-GEOM-04`)
* **The Wound**: (1) Projecting rotated 2D shapes `(topLeft, bottomRight, rotationRadians)` from `sourceExtent` to `targetExtent` by scaling `(topLeft, bottomRight)` by `(scaleX, scaleY)` *before* rotating around the center shifts rotated vertices whenever $s_x \neq s_y$ ($\mathbf{S}(s_x, s_y)\mathbf{R}(\theta) \neq \mathbf{R}(\theta)\mathbf{S}(s_x, s_y)$), masked by isotropic tests ($s_x = s_y = 2.0$); (2) stripping `.display.png`/`.thumb.png` from `reference.name` fails with `404` when proxies reside inside a nested `renditions/` directory; (3) placing ticket notes about unimplemented sibling features inside `///` doc comments violates `DOC-07`.
* **The Permanent Reflex**: (1) Compute rotated vertices in unscaled source space first and apply target `(scaleX, scaleY)` projection last, verified by an anisotropic ($s_x \neq s_y$, $\sin\theta \neq 0$) unit test (`SCAR-GEOM-04`); (2) step out of child rendition directories (`parent.name == 'renditions' ? (parent.parent ?? parent) : parent`) and mirror the multi-folder layout in unit tests; (3) record cross-ticket notes in the issue tracker/PR description, never inside `///` doc comments (`SCAR-GEOM-04`).


### 74. Domain-Value Equivalence Guards for Lossy Bi-Directional Text Editing Synchronization (`SCAR-UI-21`) & Out-of-Tree Worktree SDK Version Pinning (`SCAR-TOOL-14`)
* **The Wound**: (1) Guarding `TextEditingController.text` synchronization in `didUpdateWidget` via string equality (`controller.text != formattedFromModel`) when input is converted to a canonical unit on keystroke and formatted with rounding (`.toStringAsFixed(0)`) overwrites active decimal entry (`"68."` $\to$ `"68"`, `"68.9"` $\to$ `"69"`) (`SCAR-UI-21`); (2) running `fvm flutter test` inside an out-of-tree `git worktree` without `.fvm/` falls back to the global FVM SDK (`SCAR-TOOL-14`).
* **The Permanent Reflex**: (1) Gate `controller.text` synchronization in `didUpdateWidget` on parsed canonical domain-value equivalence within $\epsilon > \frac{1}{2}\Delta_{\text{display}}\cdot k$ (`(parsedCanonical - widgetValue).abs() <= epsilon`) (`SCAR-UI-21`); (2) symlink `ln -s "$MAIN_REPO/.fvm" "$WORKTREE/.fvm"` and `ln -s "$MAIN_REPO/.dart_tool" "$WORKTREE/.dart_tool"` upon creating any out-of-tree `git worktree` (`SCAR-TOOL-14`).


### 79. Intra-Token Non-Breaking Space (`\u00A0`) Group Binding vs. Inter-Group Soft Delimiters in Narrow Mobile Columns, Comma-vs-Slash Cardinality Disambiguation, & Locale-Aware `NumberFormat.decimalPattern` Rendering (`SCAR-UI-22`)
* **The Wound**: (1) Formatting compound measurement/zone tokens (`"16.3 mm"`, `"1 W"`, `"1b + 2b"`) with regular ASCII spaces (`U+0020`) in narrow `Row`/`Expanded` cells breaks lines *inside* a token (`"16.3\nmm"`), whereas `TextOverflow.ellipsis` truncates safety-critical numbers; (2) using `' / '` for both positionally paired options (`"45° / 60°"`) and unpaired multi-value options (`"16.3\u00A0mm / 26\u00A0mm"`) creates false $1\text{-to-}1$ correspondence; and (3) `.toStringAsFixed(1)` hardcodes `.` in comma-decimal locales and emits trailing `.0`.
* **The Permanent Reflex**: (1) Bind every indivisible value-plus-unit or compound-zone group with `\u00A0` (`'${formattedNumber}\u00A0mm'`, `'1b\u00A0+\u00A02b'`) while retaining ASCII spaces after inter-option delimiters (`', '` or `' / '`); (2) reserve `' / '` strictly for positionally paired cross-column options and join unpaired multi-value options with `', '`; and (3) format user-facing decimal measurements via `NumberFormat.decimalPattern(locale)..maximumFractionDigits = 1` (`SCAR-UI-22`).


### 83. Post-Compaction Readerboard Mermaid DAG Preservation (`SCAR-PROC-133`), Reactive Subagent Wakeup Without `manage_subagents`/`schedule` Spin-Locks (`SCAR-PROC-136`), In-Repo Rule Attractor Override (`SCAR-PROC-140`), and GraphQL `reviewThreads` Quiescence + Single-Call Batched Bot Thread Resolution / Post-Push Approval Dismissal Barrier (`SCAR-PROC-141`)
* **The Wound**: (1) Overwriting `<brain>/state/99_next_action.md` with plain bullets strips the Multi-Row Phase-Stacked Mermaid Commitment DAG (`SCAR-PROC-133`), while calling `manage_subagents` + `schedule` in an intra-turn retry loop creates a polling spin-lock (`SCAR-PROC-136`); (2) reading in-repo `AGENTS.md` before `SKILL.md` hijacks `<scratch>` into `<repo>/scratch/`, triggers bare monorepo-wide test sweeps, or executes Depth-0 rebases (`SCAR-PROC-140`); and (3) omitting GraphQL `reviewThreads` from Target 70 leaves `mergeStateStatus == "BLOCKED"` under `"Require conversation resolution before merging"`, per-thread sequential LLM resolution calls burn $2N$ turns, and pushing before `review / publish` re-approves on the new commit SHA prematurely triggers human reviewer escalation (`SCAR-PROC-141`).
* **The Permanent Reflex**: (1) Preserve the 3-row Phase-Stacked Mermaid Commitment DAG (`flowchart TD` with `direction LR` subgraphs) and `T00`..`T90` checklist on every `99_next_action.md` write (`SCAR-PROC-133`), and immediately yield (`tool_calls: []`) after invoking a subagent or when an active timer exists (`SCAR-PROC-136`); (2) read `SKILL.md` in Turn 1 before `AGENTS.md`, write all `<brain>/state/*.md` cards (`00`..`99`) with `UserFacing: true` and `<scratch>` = `<brain>/scratch` (`UserFacing: false`), run package-scoped test scripts from the repo root, and route conflicted PR rebases through `Target 15 -> Target 20 -> Target 30` (`SCAR-PROC-140`); and (3) query GraphQL `reviewThreads(first:100)` in Target 70 (`readyToLand` requires `unresolvedThreads == 0`), batch-resolve addressed **bot** `PRRT_...` threads at `triage-push` in a single aliased GraphQL `resolveReviewThread` mutation + shell `+1` loop ($O(1)$ LLM turns), re-enter Target 70 (`schedule(120s)`) after every `git push` until `review / publish` completes on the new SHA, and never edit files, amend commits, force-push, or assign a human reviewer inside Target 80 (`SCAR-PROC-141`).



#### 💉 Synthetic Scar: Multi-Input Modal Synthetic Focus in Widget Testing
* **The Pathogen / Wound**: Calling `tester.enterText(fieldFinder, text)` directly on form fields inside multi-input modals leaving the text input connection on another field or causing synthetic focus loss flakiness.
* **The Antigen / Vulnerability Vector**: Invoking `enterText` without preceding tap or settle pump in complex modals with multiple text controllers.
* **The Antibody / Permanent Reflex**:
  1. *Explicit Tap & Settle*: Always execute `await tester.tap(finder)` followed by `await safePumpAndSettle(tester)` prior to `tester.enterText` in modal widget tests.


#### 💉 Synthetic Scar: WoltModalSheet Intermediate Index Decrement Bounce
* **The Pathogen / Wound**: Popping a dynamically pushed `WoltModalSheet` page triggers a transient visual flash or intermediate state bounce to the preceding adjacent index (for example index 1) before settling on the intended destination ancestor page (for example index 0).
* **The Antigen / Vulnerability Vector**: Calling `sheet.popPage()` before updating the current page index. Because `WoltModalSheet.popPage()` checks `if (_currentPageIndex == _pages.length) _currentPageIndex--;`, popping while at index $N$ automatically decrements the active index and fires `pageIndexNotifier` for $N-1$; capturing an ancestor context eagerly instead of resolving `WoltModalSheet.of(context)` lazily via `Builder`.
* **The Antibody / Permanent Reflex**:
  1. *Invert Navigation Sequence*: Always invoke `sheet.showPageWithId(returnToPageId)` (or `sheet.showAtIndex(...)`) before calling `sheet.popPage()`. Because `_currentPageIndex` is set to the destination index prior to removal, `_currentPageIndex != _pages.length` holds true and no intermediate decrement occurs.
  2. *Lazy Context Resolution via `Builder`*: Wrap `leadingNavBarWidget` back buttons in a `Builder` widget so `WoltModalSheet.of(context)` resolves against the mounted button's context rather than eagerly binding to a stale or ancestor context.


#### 💉 Synthetic Scar: Form Input Clobbering under Reactive Streaming (`SCAR-UI-16`)
* **The Pathogen / Wound**: In-flight keystroke clobbering, cursor-position jumping to index 0, and virtual keyboard flickering during real-time reactive streaming.
* **The Antigen / Vulnerability Vector**: The Active Controller Clobbering Trap. Re-assigning `controller.text = newText` unconditionally whenever the reactive state emits, disregarding whether the user is actively typing into the field.
* **The Antibody / Permanent Reflex**: The Active Focus Guard Invariant. Bind the input widget to a dedicated `FocusNode`. During reactive updates, never mutate `controller.text` if `focusNode.hasFocus` is true unless external text has explicitly diverged from internal buffer state.


#### 💉 Synthetic Scar: Dual-Resolution Child Leak in Declarative UI Engines (`SCAR-A2UI-01`)
* **The Pathogen / Wound**: Dynamic child components failing to be extracted from root-element scanner passes, erroneously categorizing them as roots and rendering them twice on screen.
* **The Antigen / Vulnerability Vector**: Static Property Extraction Bias. Scanning only raw declared properties (`props['children']`) while failing to evaluate dynamic expression bindings (`resolvedProps`).
* **The Antibody / Permanent Reflex**: Dual-Resolution Traversal Invariant. Child component extractors in declarative rendering engines must inspect both static declared AST properties and dynamically evaluated expressions (`resolvedProps`) before classifying any node as a root element.


#### 💉 Synthetic Scar: Component Graph Cycle Traps (`SCAR-A2UI-02`)
* **The Pathogen / Wound**: Unbounded synchronous recursion during the layout/build pass, crashing the host Dart VM with fatal `StackOverflowError` exceptions.
* **The Antigen / Vulnerability Vector**: Unvalidated AI-Generated Component Graphs. Assuming dynamic layout payloads generated by LLMs are acyclic DAGs.
* **The Antibody / Permanent Reflex**: Traversal Path Cycle Defense. Container builders must track an active build path set (`_activeBuildPath`). If a component ID is encountered that already exists in the active path, terminate recursion immediately and return `SizedBox.shrink()`.


#### 💉 Synthetic Scar: Global Active-Pointer Monopolization in Multi-Surface Viewports (`SCAR-UI-19`)
* **The Wound**: In multi-surface or multi-view interfaces (such as split-screen panes, tabbed wizards, or dashboards), presentation widgets bind exclusively to a single global active-surface pointer in the state container. Rendering multiple surfaces simultaneously causes sibling views to fight over the active pointer, thrashing and hijacking each other's layout on navigation.
* **The Antigen / Vulnerability Vector**: The Monolithic Active-Viewport Fallacy.
* **The Antibody / Permanent Reflex**: The Multi-Surface Targeted Rendering & Non-Mutating Query Invariant ($\operatorname{Render}(\text{View}, s_{\text{target}}) \implies \operatorname{TargetedQuery}(\text{Container}, s_{\text{target}}) \land \neg \operatorname{Mutates}(\text{GlobalActivePointer})$). Presentation view widgets must accept an optional targeted identifier parameter (`surfaceId`), backed by non-mutating query methods on the state container (`getSurfaceReady(surfaceId)`), enabling concurrent targeted rendering from a single shared container without mutating global active state.


#### 💉 Synthetic Scar: Zero-Chunk LLM Stream Abort & Dangling User Turn API Rejection (`SCAR-GENUI-01`)
* **The Wound**: In conversational or generative UI architectures integrating streaming LLM backends (such as Google Gemini, Firebase AI/Genkit, or Anthropic Claude), conversational turns strictly alternate between user and assistant/model roles. An optimistic user turn is added to chat history before stream initiation. If the stream aborts before emitting a single chunk (`chunkCount == 0`), failing to prune the optimistic user turn leaves two consecutive user turns in history on retry. Strict LLM backends reject the retry request with `INVALID_ARGUMENT: Consecutive user turns are not allowed`, permanently bricking the conversation session.
* **The Antigen / Vulnerability Vector**: Blind Stream Ingestion & Irreversible Prompt Dispatch (treating prompt dispatch and history addition as an irreversible pre-step rather than a two-phase transaction).
* **The Antibody / Permanent Reflex**: The Transactional Stream Ingestion & Alternation Invariant ($\operatorname{StreamAborted} \land \operatorname{ChunkCount} = 0 \implies \operatorname{PruneOptimisticTurn}(\text{History}) \land \operatorname{MaintainTurnAlternation}$). LLM stream ingestion must be treated as a two-phase transaction: Phase 1 ($\operatorname{ChunkCount} = 0$) is uncommitted and must prune optimistic user turns on abort; Phase 2 ($\operatorname{ChunkCount} \ge 1$) commits the user turn because the model has begun responding. Always implement chunk tracking on streaming responses and wire rollback on zero-chunk failures.


#### 💉 Synthetic Scar: Surface Recreation Collision on Stream Retry (`SCAR-GENUI-02`)
* **The Wound**: When an LLM stream errors mid-generation or an end-user re-prompts, re-executing the stream transmits a `CreateSurfaceMessage` with the existing surface ID. If the generative UI state machine rigidly enforces unique surface instantiation by throwing when a surface already exists (`A2uiStateError [STATE_ERROR]: Surface <id> already exists`), the retry attempt crashes fatally, bricking the dynamic UI container upon retry.
* **The Antigen / Vulnerability Vector**: Blind Surface Registration without Idempotent Reset (assuming `CreateSurfaceMessage` only occurs once per unique ID).
* **The Antibody / Permanent Reflex**: The Idempotent Surface Recreation Invariant ($\forall m \in \text{CreateSurfaceMessage}, \operatorname{Exists}(m.\text{surfaceId}) \implies \operatorname{DeleteSurface}(m.\text{surfaceId}) \prec \operatorname{AddSurface}(m.\text{surfaceId})$). Generative UI state machines must expect retries and idempotent restarts; upon receiving `CreateSurfaceMessage` for an existing surface, the engine must safely reset and recreate or overwrite the surface rather than throwing fatal runtime assertion errors.


#### 💉 Synthetic Scar: The Dialog Pop Context Decoupling Hazard (`SCAR-UI-20`)
* **The Wound**: Error snackbars (`ScaffoldMessenger.showSnackBar`) intended to report asynchronous upload or mutation failures are silently swallowed when the user dismisses a dialog, modal, or screen before the network operation completes.
* **The Antigen / Vulnerability Vector**: The False Mounted Guard Local Minimum. Synchronously capturing `final messenger = ScaffoldMessenger.of(context)` before the async gap, but guarding the subsequent catch block with `if (context.mounted)`. Because `context` belongs to the dismissed modal dialog, `context.mounted` is `false`, destroying the decouple intent.
* **The Antibody / Permanent Reflex**: Presentation Receiver Lifecycle Invariant ($\operatorname{NotifyOnAsyncCompletion}(R, C) \implies \operatorname{Guard}(R.\text{mounted}) \land \neg C.\text{mounted}$). When capturing a service receiver before an async gap to decouple presentation from triggering widgets, guard presentation using the receiver's own lifecycle state (`if (messenger.mounted)`) or `if (mounted)` on the enclosing stateful widget.


#### 🩹 Synthetic Scar: GenUI Surface Readiness Classification Parity & Action Context Extraction (`SCAR-GENUI-05`)
* **The Wound**: Divergent surface readiness state emission between streaming (`IngestStream`) and discrete message dispatches (`ProcessMessage`), causing an empty component surface (`surface.componentsModel.all.isEmpty`) to emit `SurfaceStreaming` in streaming mode but prematurely emit `SurfaceReady` in discrete message mode, producing UI flicker or blank-card flashes in `A2uiSurfaceView`. Furthermore, action buttons (`A2uiButton`) drop contextual action data (`action.context`) when payloads are normalized into nested `{'event': action}` maps.
* **The Antigen / Vulnerability Vector**: Assuming discrete messages represent complete transitions while streaming chunks represent gradual progress, bypassing transport parity. Inspecting action maps only at the root level without checking nested event schemas.
* **The Antibody / Permanent Reflex**: The Canonical Snapshot Consolidation & Parity Invariant. Consolidate all surface state snapshot emissions into a single canonical helper (`_emitSurfaceSnapshot`). Empty component surfaces MUST emit `SurfaceStreaming` across both streaming and discrete message transports until components arrive. Extract action context from both nested `eventMap['context']` and outer `sourceAction['context']`.


### 34. Salient Terminal Finis Banner & Persistent Readerboard Tombstone (`SCAR-PROC-101`)
* **The Wound**: Opening the final `Target 90: finish` response with `### 🎯 Active Frontier: Target 80 (land) -> Target 90 (finish)` and ending on a plain bullet point without a closing status badge makes the chat look still in-flight to the human operator, and running `rm -rf <brain>/state` destroys the `99_next_action.md` Live Memento Readerboard artifact.
* **The Permanent Reflex**: Never title the `Target 90: finish` response `Active Frontier` (use `### ✅ Workflow Complete: Issue #<ID> (PR #<PR>) Merged & Closed`), always conclude with the `**Workflow Status**: ✅ **COMPLETE (make finish satisfied)**` footer badge, and never delete `<brain>/state/99_next_action.md` (leave it in its final `[x]` tombstone state).


### 37. GenUI Navigation Coordinate Decoupling, Per-Surface Revision Clocks & Empty-Surface Target Streaming Fallback (`SCAR-GENUI-06` / Local Package Alias `SCAR-GENUI-7`)
* **The Wound**: (1) Embedding `activeSurfaceId` inside `SurfaceReady` and driving `SurfaceReady.version` from a single global `_surfaceVersion` counter causes `SelectSurface` tab switches to bump content versions and triggers redundant `_reconcileBinders()` passes on pinned split-pane `A2uiSurfaceView` instances; (2) omitting `SurfaceStreaming` inside `if (targetId != null)` in `A2uiSurfaceView.build` renders a blank tree instead of `_buildStreaming` on empty streaming surfaces (`SCAR-GENUI-05`).
* **The Permanent Reflex**: Expose active navigation focus as an orthogonal signal (`activeSurfaceId` / `activeSurfaceIdValue`), track monotonic content revisions per surface (`_surfaceVersions[surfaceId]`), guard `_reconcileBinders()` on `(_lastReconciledSurfaceId, _lastReconciledVersion)`, and handle `if (targetState is SurfaceStreaming) return _buildStreaming(context, targetState);` inside `if (targetId != null)`.


### 53. Leaf-Scoped `_BoundComponentWidget` Subscriptions & Immutable `ancestorPath` Cycle Closures, Cycle-Safe Recursive Collection Equality (`_Pair`), Bounded LRU Regex Cache (`SCAR-GENUI-07`), and Zero-Write Turn-Yield Under Background Tasks (`SCAR-PROC-111`)
* **The Wound**: (1) One-shot `resolvedProps.value` reads left leaf widgets deaf to `DataModel.set`, and stateful `_BoundComponentWidget`s broke mutable `_activeBuildPath` cycle tracking; (2) `is Map<String, dynamic>` failed on uncast maps, `.length` hashes collided, unidirectional `Set` matching equated duplicate maps, and uncached `RegExp` wasted CPU (`SCAR-GENUI-07`); (3) writing `99_next_action.md` while `sleep 20 && gh ...` was `RUNNING` in `task-185` caused latent-anxiety confabulation (`SCAR-PROC-111`).
* **The Permanent Reflex**: (1) Subscribe each `_BoundComponentWidget` to `binder.resolvedProps.subscribe(...)` with an immutable `Set<String> ancestorPath` closure, cycle-safe `deepEquals`/`deepHashCode` (`_Pair`), and a 100-entry LRU regex cache catching `on FormatException` (`SCAR-GENUI-07`); (2) never use `sleep` in `run_command`, and yield (`tool_calls: []`) without writing `99_next_action.md` while any task/subagent is `RUNNING` (`SCAR-PROC-111`).


### 59. Flutter SDK Cache Metadata Invalidation & Bypassed Runner Trap (`SCAR-FLUTTER-02`)
* **The Wound**: In modern Dart/Flutter SDK distributions (Dart 3.x+ / Flutter 3.16+), `dart pub` detects the Flutter SDK by checking for `$FLUTTER_ROOT/bin/cache/flutter.version.json`. When an environment manager, CLI wrapper, or tool runner (such as legacy Puro) blindly deletes `flutter.version.json` whenever the legacy `bin/cache/version` file is missing (to coerce the Flutter CLI runner into re-populating both files), subsequent direct invocations of Dart (`puro dart pub`, `puro dart run build_runner build`) that bypass the Flutter CLI runner crash catastrophically: `Because <pkg> depends on flutter_test from sdk which doesn't exist (the Flutter SDK is not available), version solving failed.`
* **The Trap**: Destructive Legacy Coercion & Bypassed Subprocess Assumption. Vanilla LLMs attempt to satisfy legacy single-file expectations (`bin/cache/version`) by destroying modern JSON cache files (`flutter.version.json`), assuming that subsequent execution will automatically trigger the parent tool runner to regenerate both. When an environment runner bypasses that tool and executes downstream compilers directly with environment variables, the destroyed cache metadata is never regenerated.
* **The Permanent Reflex**: **The Flutter SDK Cache Metadata Invariance & Non-Destructive Synchronization Invariant**:
  $$\operatorname{Valid}(\text{FlutterSDK}) \iff \operatorname{Exists}(\texttt{\$FLUTTER\_ROOT/bin/cache/flutter.version.json}) \land \operatorname{Exists}(\texttt{\$FLUTTER\_ROOT/bin/cache/version})$$
  1. *Non-Destructive Legacy Synchronization*: Never delete `flutter.version.json` when `bin/cache/version` is absent. Parse `frameworkVersion` from `flutter.version.json` and synthesize `bin/cache/version` directly, leaving the source JSON intact.
  2. *Pre-Execution Runner Invariant*: Direct invocations of Dart tools (`dart pub`, `dart test`, `dart run`) that depend on the Flutter SDK must execute a high-performance $O(1)$ fast-path existence check on `flutter.version.json` and invoke `flutter --version --machine` (or equivalent) to regenerate missing metadata before launching the Dart binary.
  3. *Atomic Upgrade Invalidation*: When upgrading or wiping an SDK environment, invalidate both `bin/cache/version` and `bin/cache/flutter.version.json` concurrently.
  4. *Hermetic In-Memory Verification*: Verify metadata synchronization using hermetic in-memory filesystems (`MemoryFileSystem`) exercising all 6 truth-table branches (valid extraction, stale overwrite, identical-content no-op, missing JSON no-op, malformed JSON purge, and missing `frameworkVersion` purge).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-FLUTTER-02}) = \text{Step } 2 \ (\text{Archaeology}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review - Pillar 3 \& 6})$


### 60. Single-Page Application (SPA) Dynamic Route Lifecycle Hook Blindness (`SCAR-SSR-06`)
* **The Wound**: In client-hydrated static websites or SPAs (Jaspr, Flutter Web, Svelte, React), dynamically navigating between chapters or item permalinks mounts new markdown content into the DOM, but mathematical typesetting engines (KaTeX) or syntax highlighters never run, leaving equations as raw LaTeX strings (`$\Phi...$`, `$$\nabla...$$`).
* **The Trap**: Static Lifecycle Blindness (`DOMContentLoaded`). Developers attach typesetting or highlighting engines exclusively to `DOMContentLoaded`, which fires once on initial page load. Dynamic client-side route transitions swap DOM subtrees without reloading the document, leaving dynamically mounted components unparsed.
* **The Permanent Reflex**: **The SPA Dynamic Route Lifecycle Hook Invariant**:
  $$\operatorname{Event}(\text{ClientRouteTransition}) \lor \operatorname{ComponentMount}(\text{MarkdownView}) \implies \operatorname{InvokeHook}(\texttt{renderKatexMath}())$$
  1. *Idempotent Ambient Hook*: Wrap DOM transformation engines in an idempotent global helper (`window.renderKatexMath = function() { ... };`).
  2. *Dual-Trigger Invocation*: Invoke the hook on `DOMContentLoaded` and re-invoke it on every client route transition inside the router/navigation cubit (via a post-render microtask / `Timer.run`), as well as during component mount lifecycles (`initState`).
  3. *Universal Error Isolation Boundary (`SCAR-ERR-02`)*: Guard JS interop calls behind `if (kIsWeb)` and catch strictly `on Exception catch (_) {}` (never bare `on Object catch`), ensuring headless VM tests execute cleanly.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-SSR-06}) = \text{Step } 2 \ (\text{Archaeology}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review - Pillar 3 \& 6})$


### 61. Imperative `setState` Virtual DOM Thrashing in Reactive Web Components (`SCAR-SSR-08`)
* **The Wound**: In client-hydrated reactive web applications (Jaspr, Flutter Web, Svelte, React), binding high-frequency reactive state containers (such as `Bloc`, `Cubit`, or SSE streams) to an imperative top-level `setState(() {})` listener inside a `StatefulComponent` causes severe Virtual DOM thrashing. When streaming token chunks at 20–50ms intervals, each chunk arrival triggers a full-page virtual DOM diff and re-render. Active `<textarea>` and `<input>` elements lose cursor position, selection range, and keyboard focus mid-typing, while unrelated static panels repeatedly re-evaluate declarative trees on every token chunk.
* **The Trap**: Attaching `cubit.state.subscribe((_) => setState(() {}))` or `_stream.listen((_) => setState(() {}))` at the host page level as a quick way to ensure UI synchronization, assuming virtual DOM diffing makes whole-page rebuilds practically free.
* **The Permanent Reflex**: **The Scoped Declarative Rebuild Invariant**:
  $$\forall \text{StreamEvent } e \in \operatorname{HighFrequencyStream}, \quad \operatorname{RebuildTarget}(e) \equiv \operatorname{LeafSubtree}(e) \land \neg \operatorname{FullPageSetState}()$$
  1. *Eliminate Page-Level Subscriptions*: Never attach `cubit.state.subscribe((_) => setState(() {}))` in the top-level host page for high-frequency or streaming states.
  2. *Declarative Component Scoping*: Wrap individual panels in declarative reactive builders (such as `BlocSignalBuilder<B, S>`). Keep interactive form editors and static chrome completely outside the streaming rebuild scope.
  3. *Selective Predicate Gating (`buildWhen`)*: For panels that display multiple data feeds (such as action dispatch logs alongside surface state badges), attach fine-grained predicates (for example `buildWhen: (prev, curr) => prev.actionLog != curr.actionLog`) so individual list items or badges only rebuild when their specific state partition mutates.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-SSR-08}) = \text{Step } 2 \ (\text{Archaeology}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review - Pillar 3 \& 6})$


### 62. In-Flight Framework Migration Skill Preemption & Upstream AST Drift (`SCAR-PROC-164`)
* **The Wound**: During `git rebase origin/main`, upstream commits introduce a framework migration (such as migrating from `package:flutter/material.dart` to standalone `package:material_ui/material_ui.dart`). The agent treats compile errors as local typos, guesses imports, or omits mandatory delegates (`appLocalizationsDelegates`), causing test failures and burning context tokens until the operator nudges.
* **The Trap**: Local symptom patching & training hallucination instead of consulting authoritative migration manuals.
* **The Permanent Reflex**: Upon detecting upstream framework migrations or unbundling, immediately consult the authoritative skill (`flutter-sdk-changelog/references/material-ui-and-cupertino-ui-migration.md` or `dart-sdk-changelog`) before editing. Ensure standalone `material_ui` entrypoints and test harnesses provide `appLocalizationsDelegates` (`GlobalMaterialLocalizations.delegates` + `AppLocalizations.localizationsDelegates`), and sort imports alphabetically per `directives_ordering`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PROC-164}) = \text{Step } 3 \ (\text{Rebase / Merge}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review})$


### 63. Ambient Mode Mutual Exclusion Trap — Decoupled Form Field Disablement vs. Switch Interactivity and Non-Destructive In-Memory Preservation (`SCAR-UI-23`)
* **The Wound**: In inspection and telemetry forms where an ambient condition (such as ambient natural daylight, autonomous telemetry mode, or unmetered baseline) obviates a discrete quantitative measurement, selecting the ambient mode suppresses minimum threshold validation warnings, but leaves the discrete text input field (`FormFieldDigits`) and increment/decrement steppers (`FormStepper`) interactive. Operators can continue typing numbers or clicking steppers while asserting that ambient conditions apply, storing mutually contradictory readings in certified inspection records. Conversely, naive fixes that disable the enclosing container lock out the ambient toggle switch itself, trapping the operator, or clear the underlying numeric reading to `null`, causing irreversible data loss if the toggle is flipped accidentally.
* **The Trap**: Relying solely on validation message suppression (`errorText = enabled && !isAmbientMode && value < min ? error : null`) while passing parent `enabled` directly to child inputs, or disabling the entire composite widget subtree, thereby disabling the mode switch itself.
* **The Permanent Reflex**:
  1. *Decouple Field Enablement From Switch Interactivity*: Symmetrically derive child field interactivity: `final isFieldEnabled = enabled && !isAmbientMode;`. Pass `isFieldEnabled` strictly to child numeric inputs, text editing controllers, and stepper increment/decrement buttons (`FormStepper.enabled = isFieldEnabled`, `FormFieldDigits.enabled = isFieldEnabled`), while keeping the mode toggle switch bound directly to parent `enabled` (`SwitchListTile.onChanged = enabled ? (value) => ... : null`).
  2. *Callback Defense-in-Depth*: Inside button tap or stepper handlers, add an explicit defensive guard (`if (!isFieldEnabled) return;`) to reject synthetic gesture leaks.
  3. *Non-Destructive In-Memory State Preservation*: Update the underlying value object immutably via `.copyWith(isAmbientMode: value)`. Retain the existing numeric reading in memory or storage so that toggling ambient mode off immediately restores the prior user entry without forcing re-typing.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-UI-23}) = \text{Step } 2 \ (\text{Archaeology}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review})$


### 64. Grouped Card Badge Stacking, `Flexible` Row Wrapping & Explicit Unresolved Foreign-Key Bucket Preservation (`SCAR-UI-24`)
* **The Wound**: On grouped entity cards and multi-level hierarchy headers: (1) replacing the live lifecycle chip (`Awaiting signatures`, `Finalized`, `Reviewed`) with an `Outdated` pill hides live status and pending tooltips whenever both flags hold; (2) placing raw `Text` next to icons in `Row` badges, group headers, or toggle rails overflows narrow mobile viewports (`280px–320px`) under `TextScaler.linear(2.0)` or verbose locales; (3) mapping every `resolvedEntity == null` group into the `null` default bucket merges distinct unresolved explicit `foreignId` items together.
* **The Trap**: Mutually exclusive `if / else` status pill branches, bare `Text` children in `Row` headers/badges tested only at desktop width/`1.0x` scale, and collapsing `resolvedEntity == null` with `explicitId == null`.
* **The Permanent Reflex**:
  1. Render live lifecycle status chips unconditionally inside a `Wrap` alongside any optional drift/alert pill (`Outdated`), preserving tooltips and state simultaneously.
  2. Wrap dynamic `Text` children next to icons or counters inside `Flexible` in badges, headers, and collapsible rows, and verify zero `RenderFlex` overflow at `280px–320px` width + `TextScaler.linear(2.0)`.
  3. Switch on `(resolvedEntity, explicitId)` so `(null, final id?)` preserves distinct buckets labeled by `id` while reserving the default fallback label strictly for `(null, null)`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-UI-24}) = \text{Step } 2 \ (\text{Archaeology}) \ \& \ \text{Step } 4 \ (\text{TDD Implementation}) \ \& \ \text{Step } 9 \ (\text{Adversarial Review})$


### 65. Xcode `CoreSimulator` Launch Hang Fallback & Headless Chrome Emulated-Theme Verification (`SCAR-VERIF-03`)
* **The Wound**: Automated simulator wrapper scripts relying on `python3` terminate immediately with `exit 137` under macOS AMFI, `xcrun simctl launch` on Xcode 26 `CoreSimulator` can hang indefinitely after build completion, and naive headless Chrome fallbacks can exit with malformed flags or fail dark/light contrast checks unless CDP drives viewport bounds and `Emulation.setEmulatedMedia`.
* **The Trap**: Retrying AMFI-killed `python3` wrappers or polling wedged `simctl launch` loops instead of pivoting cleanly, or capturing unverified single-theme headless screenshots.
* **The Permanent Reflex**:
  1. Resolve and boot available iPhone simulator UDIDs directly via `xcrun simctl list devices available --json | jq ...` when `python3` hits `exit 137`.
  2. If `xcrun simctl launch` stalls, shut down the simulator cleanly before launching headless Chrome (`--web-browser-flag=--headless=new`, adding `--enable-webgl --use-angle=swiftshader-webgl` if WebGL/CanvasKit blanks).
  3. Drive viewport resizing (`Browser.setWindowBounds`), color-scheme emulation (`Emulation.setEmulatedMedia`), and PNG capture (`Page.captureScreenshot`) over CDP, inspecting every screenshot with `read_file`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-VERIF-03}) = \text{Target 72 (Verification Proof)}$


### 66. Cross-Environment Puro `package_config.json` vs. Active `PATH` SDK Mismatch on `--no-pub` (`SCAR-TOOL-21`)
* **The Wound**: Running `flutter test --no-pub` (or `puro -e stable flutter test --no-pub`) in a worktree whose `.dart_tool/package_config.json` was generated by a different `puro` environment (such as a custom pinned environment `<env>`) fails to compile Flutter framework internals (`Error: The type 'SemanticsRole' is not exhaustively matched` in `semantics.dart`), because the active `PATH` `flutter_tester` engine (`dart:ui`) is paired against a mismatched `flutter` framework `rootUri` pinned in `package_config.json`.
* **The Trap**: Blind `--no-pub` reuse across worktrees and misattributing `packages/flutter/` SDK mismatches to local code edits or running bare `flutter pub get` into transitive conflicts.
* **The Permanent Reflex**:
  1. On any `flutter test --no-pub` compile error inside `packages/flutter/lib/src/...`, immediately inspect `"name": "flutter"` `rootUri` in `.dart_tool/package_config.json`.
  2. Invoke `puro -e <matching-env> flutter test --no-pub` to align the engine and framework SDKs (or intentionally run `puro -e <target-env> flutter pub get` when switching environments).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TOOL-21}) \in \{\text{Target 30 (tdd-red-green)}, \text{Target 35 (local-verification)}\}$


### 67. Package Dependencies Used Only by Generated Code Are Not Unused (`SCAR-REVIEW-37`)
* **The Wound**: During a read-only `git diff` review of a package extraction, flagging `intl` (or `flutter_localizations`) in `pubspec.yaml` as unused because no committed Dart file under `lib/` imports it overlooks gitignored generated localization files (`lib/src/generated/i18n/*_localizations*.dart`) emitted after `pub get`.
* **The Trap**: Auditing `pubspec.yaml` dependency hygiene solely via `git show` / `git grep` on committed source when `flutter: generate: true` or `l10n.yaml` is active.
* **The Permanent Reflex**:
  1. In any package with `flutter: generate: true` or `l10n.yaml`, inspect the generated output after `pub get` (or compare against a sibling localization package) before flagging `intl` or `flutter_localizations` as unused.
  2. At Target 45, cross-check every critic dependency-hygiene NBO against the worktree verifier's post-`pub get` evidence and drop counterfeit claims before posting or presenting the review.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-REVIEW-37}) \in \{\text{Target 40 (adversarial-review)}, \text{Target 45 (approved-review)}\}$




