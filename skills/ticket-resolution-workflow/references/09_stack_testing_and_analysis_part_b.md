# Stack Testing & Analysis Synthetic Scars — Part B (`09_stack_testing_and_analysis_part_b.md`)

> **Modular Partition**: Continuation of [`09_stack_testing_and_analysis.md`](./09_stack_testing_and_analysis.md) (`Items 99+`) to preserve the 40 KB single-fetch ceiling (`SCAR-PROC-99`).

### 99. Coverage Gaming via Defensive Fallback Deletion (`SCAR-TEST-45`)
* **The Wound**: When chasing `100%` line coverage, deleting an uncovered defensive `else` fallback or null-guard branch (rather than testing it or adding a pre-edit early return) inflates coverage while degrading null-safety atomicity.
* **The Permanent Reflex**: Never satisfy a coverage target by deleting defensive fallback or null-guard branches; either exercise the fallback path with a dedicated unit test or refactor it into an explicit pre-mutation early return (`if (x == null) return;`) and verify the guard path (`SCAR-TEST-45`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TEST-45}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 100. 100% Line Coverage Single-Line Branch & Vacuous Boundary Illusion (`SCAR-TEST-46`)
* **The Wound**: Single-line early returns (`if (_isDisposed) return;`) and vacuous threshold inputs (`1 << 62 < 8.64e18`) can register `100.0%` line coverage while leaving every post-dispose `true` path and `< -max` / `> +max` bounds branch completely untested.
* **The Permanent Reflex**: Exercise both `true` and `false` outcomes for every single-line guard, pass inputs strictly beyond numeric thresholds (for example `1e25`, `-1e25`), and assert the exact fallback/clamped output value rather than only container length (`SCAR-TEST-46`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TEST-46}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 101. Mock-Transport Blind Spot & Ephemeral Loopback `HttpServer` Wire-Encoding Verification (`SCAR-WIRE-02`)
* **The Wound**: Injecting a mock HTTP transport closure in 100% of unit tests leaves the default `dart:io` `HttpClient` transport unexercised, hiding wire-encoding crashes such as `HttpClientRequest` defaulting to `latin1` on `ContentType.json.mimeType` when `req.write(body)` receives multi-byte Unicode.
* **The Permanent Reflex**: Pair injectable transport unit tests with at least one zero-network ephemeral loopback `HttpServer.bind(InternetAddress.loopbackIPv4, 0)` test that exercises the real `HttpClient` wire path with multi-byte Unicode payloads (`'— → ≤ ∈ Δ 🩹'`) and malformed non-UTF-8 error responses (`SCAR-WIRE-02`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-WIRE-02}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 102. Sequential Comment/String Regex Stripping & Raw-Period Sentence Splitting (`SCAR-REGEX-03`)
* **The Wound**: Running comment-stripping regexes sequentially before string-literal stripping truncates URLs (`https://...`) inside string literals, and splitting mixed prose/code on raw `[.!?\n;]+` shatters dotted code identifiers (`Duration.zero`) into `"value == duration"` + `"zero"`, silently rendering downstream `==\s*duration\.zero` matchers unreachable dead code.
* **The Permanent Reflex**: Replace two-pass comment/string regex strippers with a single left-to-right lexical scanner tracking string quotes, raw/triple strings, `${...}` interpolation brace depth, and comments; split mixed prose/code sentences only on periods followed by whitespace or end-of-string (`SCAR-REGEX-03`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-REGEX-03}) \in \{\text{Target 15 (Archaeology)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 103. Subprocess-Fanout Integration Test Timeout Calibration on Slower CI Runners (`SCAR-CI-21`)
* **The Wound**: End-to-end tests that spawn multiple heavy child processes (for example `dart analyze` / `dart test` sandboxes) inside a single `test(...)` block can pass within `package:test`'s implicit 30-second default on fast developer hardware while failing with `TimeoutException after 0:00:30.000000` on 2-vCPU CI runners.
* **The Permanent Reflex**: Annotate subprocess-fanout integration tests with an explicit `timeout: const Timeout(Duration(minutes: 2..3))` and cap child-process concurrency (for example `--concurrency=4`) rather than relying on the 30-second default (`SCAR-CI-21`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-CI-21}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}, \text{Target 70 (CI Triage)}\}$

### 104. Multiline `\s*` Cross-Line Bleed & Inverted Substring `RangeError` (`SCAR-REGEX-04`)
* **The Wound**: Using `\s*(.*)$` or `\s*(.+)$` after a line-header delimiter in a `multiLine: true` `RegExp` allows `\s*` to consume `\n` whenever the field value is empty or whitespace-only, causing `text.substring(match.end, nextFieldMatch.start)` to crash with `RangeError` (`start > end`) and `(.+)` to swallow the next field line—a bug masked by EOF-terminated unit test fixtures.
* **The Permanent Reflex**: Strictly use horizontal-only `[ \t]*` (never `\s*`) after line-header delimiters in multiline regexes, enforce `blockEnd >= startIndex` before `substring(...)`, and test empty/whitespace-only field values with a subsequent field line below rather than at EOF (`SCAR-REGEX-04`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-REGEX-04}) \in \{\text{Target 15 (Archaeology)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 105. Baseline-Cleanliness Gate Verification Before Adding CI Format & Lint Checks (`SCAR-CI-23`)
* **The Wound**: Adding global CI enforcement gates (such as `dart format --output=none --set-exit-if-changed .` or `flutter analyze` without `--no-fatal-infos`) to `.github/workflows/ci.yml` without executing those exact commands against the full repository baseline causes CI to fail immediately on pre-existing unformatted files or `info`-level diagnostics.
* **The Permanent Reflex**: Execute every newly added CI gate command verbatim from the repository root before Target 40, and either remediate pre-existing baseline violations in-PR or align severity flags (for example `--no-fatal-infos`) with the repository baseline (`SCAR-CI-23`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-CI-23}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 106. Headless Native/GPU Constructor Vacuous Guard Illusion (`SCAR-TEST-47`)
* **The Wound**: Direct native/GPU construction in `initState()` (for example `Scene()`) throws in headless `flutter test`, leaving the resource `null` so `if (resource == null) return;` causes `didUpdateWidget` and `dispose` tests to pass vacuously with 0% active-lifecycle coverage.
* **The Permanent Reflex**: Inject a `@visibleForTesting` driver/adapter seam and test both `#HeadlessFallbackActive` and `#SceneViewActive` (active-driver `didUpdateWidget`, `onTick`, error-fallback, and `dispose()` cleanup) (`SCAR-TEST-47`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TEST-47}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 107. Stale `.vm.json` Accumulation & Missing LCOV Conversion in `dart test --coverage` (`SCAR-TEST-48`)
* **The Wound**: `dart test --coverage=<dir>` writes raw `.vm.json` shards rather than `lcov.info`, and `coverage:format_coverage --in=<dir>` aggregates every `.vm.json` file in `<dir>`—so omitting a pre-run `.vm.json` purge silently contaminates `lcov.info` with stale coverage from prior runs or deleted files.
* **The Permanent Reflex**: Dynamically parse `--coverage=<dir>` (default `'coverage'`), recursively delete existing `.vm.json` files in `<dir>` prior to `dart test --coverage=<dir>`, and invoke `dart run coverage:format_coverage --lcov --in=<dir> --out=<dir>/lcov.info` (`SCAR-TEST-48`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TEST-48}) \in \{\text{Target 20 (Plan)}, \text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$

### 108. Exact-String Equality on Re-Rounded Derived Ratios (`SCAR-TEST-49`)
* **The Wound**: Asserting exact substring equality (`contains('${(roundedA / roundedB).toStringAsFixed(2)}x')`) against report prose formatted from unrounded `double` metrics causes intermittent CI flakes near half-cent rounding boundaries (`round2(a / b) != round2(round2(a) / round2(b))`).
* **The Permanent Reflex**: Parse the printed ratio via `RegExp` and assert `closeTo(roundedA / roundedB, 0.02)` (or inject deterministic scores when testing exact string formatting) (`SCAR-TEST-49`).
* **Workflow Phase Binding**: $\Phi(\text{SCAR-TEST-49}) \in \{\text{Target 30 (TDD)}, \text{Target 40 (Critic Review)}\}$
