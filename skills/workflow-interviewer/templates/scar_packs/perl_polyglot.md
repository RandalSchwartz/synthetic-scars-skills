# Starter Scar Pack: Perl & Polyglot Engineering (RoboPerl Winter 2026)

Battle-tested invariants for modern Perl (`v5.36+`) and polyglot systems that bridge Perl with C, Rust, Dart, Python, or shell toolchains.

---

## 1. Modern Perl Lexicon (`use v5.36;`) & Strict Warnings (`SCAR-PERL-01`)
* **The Wound**: Legacy Perl scripts omitting `strict` and `warnings` silently autovivify misspelled hash keys, coerce `undef` into `0` or `""`, and mask fatal typos until production traffic hits a rare branch.
* **The Trap**: Copying pre-2010 CPAN snippets or one-liners into production modules without enabling modern lexical pragmas and subroutine signatures.
* **The Circuit Breaker**: Stop whenever authoring or modifying any `.pm`, `.pl`, or `.t` file that lacks an explicit modern version pragma.
* **The Permanent Reflex**: Begin every modern Perl module and script with `use v5.36;` (which enables `strict`, `warnings`, `signatures`, `say`, and `state` lexically; or `use strict; use warnings;` on older runtimes), and verify syntax with `perl -c` before running tests.

## 2. Deterministic Testing with `Test2::V0` (`SCAR-PERL-02`)
* **The Wound**: Ad-hoc `print "ok\n"` scripts or loose `Test::More::is()` comparisons miss deep structural drift, swallowed warnings, and unexpected extra hash keys in complex data structures.
* **The Trap**: Writing shallow string equality checks or skipping `done_testing` / warning assertions when adding regression tests.
* **The Circuit Breaker**: Never declare a Perl fix verified without a failing-then-passing `prove` run over a structured `Test2::V0` test file.
* **The Permanent Reflex**: Author tests with `use Test2::V0;`, assert exact structures with `is($got, $expected, ...)`, assert zero unexpected warnings via `warnings { ... }`, and finish every test file with `done_testing;`.

## 3. Three-Argument `open`, List-Form `system`, & Taint Safety (`SCAR-PERL-03`)
* **The Wound**: Two-argument `open(FH, $path)` or single-string `system("cmd $arg")` invokes the shell and allows crafted filenames or arguments containing `|`, `;`, or backticks to execute arbitrary commands.
* **The Trap**: Interpolating user or external strings into shell-interpreted `open`, `system`, `exec`, or backtick calls for convenience.
* **The Circuit Breaker**: Halt immediately whenever an external string approaches `open`, `system`, `qx//`, or backticks.
* **The Permanent Reflex**: Always use lexical filehandles with three-argument `open(my $fh, '<:encoding(UTF-8)', $path) or die ...`, pass explicit argument lists to `system($bin, @args)` (or `IPC::Run3` / `Capture::Tiny`), and treat external inputs strictly as untrusted data.

## 4. Reproducible Dependency Pinning (`cpanfile` & Carton) (`SCAR-PERL-04`)
* **The Wound**: Relying on globally installed system Perl modules causes "works on my laptop" failures in CI and container deployments when upstream CPAN versions drift.
* **The Trap**: Running ad-hoc `cpanm Some::Module` globally without declaring the dependency in `cpanfile` and updating `cpanfile.snapshot`.
* **The Circuit Breaker**: Before introducing any CPAN dependency, confirm where dependencies are declared and locked in the repository.
* **The Permanent Reflex**: Declare all runtime and test dependencies in `cpanfile`, pin transitive versions with `carton install` (`cpanfile.snapshot`), and run verification through `carton exec -- prove -lv t/`.

## 5. Polyglot FFI & IPC Boundary Verification (`SCAR-PERL-05`)
* **The Wound**: Bridging Perl with C (`FFI::Platypus` / XS), Python, Dart, or subprocess CLIs silently corrupts UTF-8 byte lengths, numeric precision, or exit-code semantics across the language boundary.
* **The Trap**: Testing only the Perl side with mocked adapters instead of exercising the real serialized wire format or subprocess exit contract.
* **The Circuit Breaker**: Whenever a change crosses a language or process boundary (JSON-over-stdio, FFI struct layout, or exit-code protocol), verify both sides against a shared contract test.
* **The Permanent Reflex**: Encode and decode UTF-8 explicitly at every IPC boundary (`Encode::encode_utf8` / `JSON::PP` or `Cpanel::JSON::XS`), inspect child `$? >> 8` and signal bits `$? & 127` explicitly, and include at least one end-to-end boundary integration test.
