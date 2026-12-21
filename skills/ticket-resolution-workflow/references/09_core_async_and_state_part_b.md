# Core Async & State Synthetic Scars — Part B (`09_core_async_and_state_part_b.md`)

> **Modular Partition**: Continuation of [`09_core_async_and_state.md`](./09_core_async_and_state.md) (`Items 64+`) to preserve the 40 KB single-fetch ceiling (`SCAR-PROC-99`).

### 64. `StreamSubscription` Leak Under `Future.timeout()` (`SCAR-ASYNC-18`)
* **The Permanent Reflex**: `Future.timeout()` on `await for` leaks `StreamSubscription`; own `StreamSubscription` + `Timer` + `Completer` in `try/finally`, call `request.abort()`, and assert `hasListener == false` (`SCAR-ASYNC-18`).

### 65. Partial Generation Fencing Across Reset and Finally Cleanup (`SCAR-ASYNC-19`)
* **The Wound**: Incrementing a generation counter (`_fetchGeneration`) in `reset()` without clearing `_isFetching = false`, gating `finally` cleanup (`if (generation == _fetchGeneration)`), and fencing sibling `await` fetch methods silently drops reconnect calls after `reset()` and lets stale pre-`reset()` completions clobber active state or resurrect old history.
* **The Permanent Reflex**: Clear `_isFetching = false` and `_isLoading = false` inside `reset()`, capture `final generation = _fetchGeneration;` in every async fetch method, and gate both post-`await` state mutations AND `finally` flag resets / `notifyListeners()` on `!_isDisposed && generation == _fetchGeneration` (`SCAR-ASYNC-19`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-ASYNC-19}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 66. `StreamController` Backpressure Forwarding & Memoized Error-Isolated `onCancel` Bridge (`SCAR-ASYNC-20`)
* **The Wound**: Treating local byte-stream drain into `request.sink` as server confirmation shows premature completion before HTTP `200`/`201`, while replacing `addStream` with manual `source.listen(sink.add)` drops downstream `pause`/`resume` backpressure and double-cancels `sourceSub` across `onCancel` and failure teardown.
* **The Permanent Reflex**: Keep local stream progress strictly `< 1.0` until HTTP `200`/`201` confirms; bridge `file.openRead()` through a `StreamController` forwarding `onPause`/`onResume` to `sourceSub` with a single memoized, error-isolated `cancelSource()` shared across `onCancel` and external `cancelPipe` teardown (`SCAR-ASYNC-20`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-ASYNC-20}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 67. Subprocess `Process.exitCode` vs. `stdout`/`stderr` Pipe Drain Race & Malformed-UTF-8 Isolation (`SCAR-ASYNC-21`)
* **The Wound**: Calling `outSub.cancel()` and `errSub.cancel()` immediately after `await proc.exitCode` truncates unread OS kernel pipe chunks before Dart's event loop drains them, and decoding subprocess streams with bare `utf8.decoder` crashes the root Zone with `FormatException` on non-UTF-8 output bytes.
* **The Permanent Reflex**: On normal exit (`!timedOut`), await `outDone.future` and `errDone.future` (`onDone` completers) before cancelling stream subscriptions (reserving immediate bounded cancellation for `SIGKILL` timeouts), and decode subprocess pipes via `const Utf8Decoder(allowMalformed: true)` with an explicit `onError` listener (`SCAR-ASYNC-21`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-ASYNC-21}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 68. `dart:io` `HttpClientRequest` Implicit `latin1` Fallback on `ContentType.json.mimeType` (`SCAR-WIRE-02`)
* **The Wound**: Setting `Content-Type` to `ContentType.json.mimeType` (`'application/json'`, omitting `; charset=utf-8`) causes `dart:io` `HttpClientRequest.encoding` to default to `latin1`, throwing `ArgumentError` on `req.write(body)` whenever JSON payloads contain Unicode code points `> 0xFF` (`—`, `→`, `≤`, `🩹`) or silently emitting corrupt Latin-1 bytes for `0x80..0xFF`.
* **The Permanent Reflex**: Set `ContentType.json.toString()` (`'application/json; charset=utf-8'`), encode outbound JSON payloads explicitly to UTF-8 bytes via `req.add(utf8.encode(body))`, decode responses with `const Utf8Decoder(allowMalformed: true)`, and verify the default `HttpClient` transport against an ephemeral loopback `HttpServer` with multi-byte Unicode (`SCAR-WIRE-02`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-WIRE-02}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 69. Verified Read-Back Before Legacy-Key Deletion & Synchronous Storage Narrowing in Pre-Hydration Migration (`SCAR-STORAGE-20`)
* **The Wound**: In one-time pre-hydration legacy key migration inside a synchronous constructor, calling `bridge.removeStorage(legacyKey)` immediately after `storage.write(newKey, payload)` silently destroys the user's only copy of their state if the underlying adapter swallows `QuotaExceededError`; additionally, typing the migration helper to a `FutureOr<void>` storage supertype forces discarded futures or brittle `writeResult.catchError(...)` branches that throw `ArgumentError` on non-`void` `Future<T>` rejections and lose `StackTrace` when using `throw error;`.
* **The Permanent Reflex**: (1) Verify `storage.read(newKey) != null` before calling `bridge.removeStorage(legacyKey)`; (2) narrow synchronous pre-`super(...)` migration helpers to strictly synchronous storage subtypes (for example `WebLocalStorageHydratedStorage`); and (3) keep `if (error is Error) rethrow;` with `SCAR-ERR-02` comments in synchronous `on Object catch (error)` blocks and test `StateError` rethrow across read, write, verification read, and delete injection points (`SCAR-STORAGE-20`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-STORAGE-20}) \in \{\text{Target 15 (Archaeology)}, \text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 70. Human-Facing Display Label as Implicit Cross-Scope Join Key (`SCAR-DATA-10`)
* **The Wound**: Renaming a human-facing UI label (`displayName`) to disambiguate colliding catalog entries silently breaks undocumented cross-scope lookup tables keyed by exact `displayName` string equality, degrading live bindings to static text or dropping quick-fix actions while unrelated tests stay green.
* **The Permanent Reflex**: Before renaming any `displayName`, `label`, or title, audit all runtimes for string-keyed lookup maps (`ByDisplayName`, `ByName`, exact-name fallbacks), promote fragile matches to explicit ID-to-ID mappings in the single source of truth, regenerate derived catalogs, and add red-green tests verifying both distinct labels and preserved cross-scope resolution (`SCAR-DATA-10`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-DATA-10}) \in \{\text{Target 15 (Archaeology)}, \text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 71. Two-Arm `switch` Silent Type Coercion in `FormatException` Decoder Migrations (`SCAR-DATA-11`)
* **The Wound**: Migrating JSON decoders from `as T` / `as T? ?? default` (which throw `TypeError` and quarantine corrupt records) to two-arm `switch` expressions (`final bool v => v, _ => false`) or `if (v is String)` map loops silently coerces non-null wrong-type values (`'false'`, `'true'`, `1`) into plausible domain defaults, drops map entries, defaults discriminators to legacy variants, and flips boolean flags used in downstream calculations.
* **The Permanent Reflex**: Always use a three-arm `switch` on nullable/defaulted fields (`null => default`, `final T v => v`, `_ => throw const FormatException('Invalid field: <name>')` with `source == null` and no raw payload), reject non-null wrong-type discriminators/IDs/map entries instead of dropping them, and unit-test all three input classes (`null`/missing, valid type, non-null wrong type) (`SCAR-DATA-11`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-DATA-11}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}, \text{Target 70 (Bot Triage)}\}$
