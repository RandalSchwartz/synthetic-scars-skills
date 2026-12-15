# Starter Scar Pack: Core Systems Physics

Universal systems invariants that protect against async teardown leaks, wall-clock drift, silent error swallowing, and fail-open validation boundaries across any language or runtime.

---

## 1. Async Stream Teardown & Cancellation Discipline (`SCAR-CORE-ASYNC-01`)
* **The Wound**: Background subscriptions, timers, or worker futures continue firing after their owning scope or component is disposed, triggering use-after-dispose crashes, zombie callbacks, or memory leaks under load.
* **The Trap**: Attaching a listener or spawning a background future in `init` / constructor without storing the handle or cancelling it in teardown (`dispose`, `close`, `defer`, `finally`).
* **The Circuit Breaker**: Halt before finalizing any class or module that creates a subscription, timer, file handle, or socket. Verify who owns its lifetime and where cancellation is guaranteed.
* **The Permanent Reflex**: Every resource acquisition must be paired with deterministic teardown in the same scope (or a registered teardown hook in tests), and async callbacks must guard against post-disposal execution before mutating state.

## 2. Monotonic Clocks vs. Wall Clocks (`SCAR-CORE-TIME-01`)
* **The Wound**: Measuring elapsed durations, timeouts, or rate-limit windows with wall-clock timestamps (`DateTime.now()`, `time.time()`, `System.currentTimeMillis()`) fails silently or throws negative durations during NTP adjustments, leap seconds, or daylight-saving jumps.
* **The Trap**: Subtracting two wall-clock timestamps because wall-clock APIs are the first autocomplete suggestion.
* **The Circuit Breaker**: Stop whenever code computes `end - start` for timeouts, backoff timers, benchmarks, or retry budgets.
* **The Permanent Reflex**: Use monotonic clocks (`Stopwatch`, `time.monotonic()`, `std::time::Instant`, `Time::HiRes::clock_gettime(CLOCK_MONOTONIC)`) for all elapsed-time measurements and reserve wall clocks strictly for human-facing timestamps and persisted UTC audit logs.

## 3. Fail-Closed Validation Boundaries (`SCAR-CORE-SEC-01`)
* **The Wound**: A parser, sanitizer, or authorization check catches an unexpected exception, logs a warning, and returns `true` or falls back to raw unsanitized input, silently leaking secrets or bypassing invariants.
* **The Trap**: Writing defensive `try / catch` wrappers that swallow errors to "keep the pipeline running" at security or data-integrity boundaries.
* **The Circuit Breaker**: Whenever an error handler sits on a gate (authentication, schema validation, confidentiality audit, or atomic publish), refuse to fall back to a permissive default.
* **The Permanent Reflex**: Security, confidentiality, and schema gates must fail closed: abort the operation, delete any partial staging artifacts, and surface an explicit typed error with a non-zero exit code.

## 4. Explicit Resource Disposal & Atomic Staging (`SCAR-CORE-IO-01`)
* **The Wound**: Writing output artifacts directly into the destination directory leaves half-written, corrupt, or un-audited files behind when a build or write fails mid-flight.
* **The Trap**: Overwriting the live output directory in place before verification completes.
* **The Circuit Breaker**: Stop before writing directly to a release or destination path.
* **The Permanent Reflex**: Build into an isolated sibling staging directory, run all verification and audit checks against staging, delete staging immediately on any failure, and swap into the destination only after every gate passes.
