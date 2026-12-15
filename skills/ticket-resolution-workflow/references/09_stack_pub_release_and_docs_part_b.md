# Stack-Specific Synthetic Scars: Pub Release & Docs (Part B)

> Continuation of [09_stack_pub_release_and_docs.md](./09_stack_pub_release_and_docs.md).

### 87. First-Release Verified Publisher Administrative Transfer Gate (`SCAR-PUB-10`)
* **The Wound**: Following an initial `1.0.0` publication of a newly introduced monorepo package, `flutter pub publish` or `dart pub publish` exits with code 0 (`Successfully uploaded ... version 1.0.0`). The agent immediately declares publication complete, closes the tracking issue, and triggers downstream static documentation deployments. However, on `pub.dev`, the package remains attributed to an unverified personal developer account instead of the organization's verified publisher domain (for example `blocsignal.dev`). Verified publisher score badges, package discovery indexing, and documentation aggregators fail to associate the new package with the ecosystem.
* **The Trap**: The CLI Exit 0 Sufficiency Illusion. Assuming that because package archive bytes were accepted by the package registry server without error, the package publication lifecycle is finished. Package registries intentionally partition automated CLI upload authorization from administrative verified publisher domain transfers (which require explicit web-authenticated domain administration access at `pub.dev/packages/<package>/admin`). The agent treats upload as terminal completion, omitting the mandatory human administrative handoff.
* **The Permanent Reflex**: **The Verified Publisher Administrative Transfer Gate (`SCAR-PUB-10`)**:
  $$\operatorname{InitialRelease}(\text{Package}, \text{1.0.0}) \implies \operatorname{SurfaceTransferURL}(\texttt{pub.dev/packages/\$PKG/admin}) \prec \operatorname{DeclarePublishComplete}()$$
  1. *Detect Initial Release*: When publishing a package for the first time ($v = 1.0.0$ or first registry entry):
  2. *Surface Explicit Portal Link*: Immediately output the direct administrative transfer URL in sovereign chat (`https://pub.dev/packages/<package>/admin`).
  3. *Operator Confirmation Gate*: Pause and await operator confirmation (`"new package assigned to <domain>!"`) before closing parent tracking tickets, tagging milestones, or deploying downstream static documentation websites that depend on verified package metadata.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PUB-10}) = \{\text{Target } 80: \text{land-and-publish}\}$

### 88. Re-Exported Transitive Dependency SemVer Blindness (`SCAR-PUB-11`)
* **The Wound**: A package $P$ upgrades a direct dependency $D$ across a breaking boundary (for example `a2ui_core: ^0.3.0` $\to$ `^0.7.0`, where `0.x` minors are breaking in Dart SemVer) while $P$'s own `lib/` files only add new features without removing symbols authored directly inside $P$. Because $P$ publicly re-exports $D$ (`export 'package:...';`) or exposes $D$'s types in $P$'s public signatures, bumping $P$ as a minor release (`1.1.0`) silently delivers breaking upstream API removals and disjoint `0.x` constraints to downstream `^1.0.0` consumers.
* **The Trap**: The Local-Diff SemVer Illusion. Inspecting only `git diff <last-tag>..HEAD -- <pkg>/lib/` for deleted classes authored inside $P$ itself and overlooking `export` directives and transitive types exposed in $P$'s public API.
* **The Permanent Reflex**: **The Re-Exported Dependency SemVer Audit (`SCAR-PUB-11`)**:
  $$\big(\operatorname{PubliclyExposed}(P, D) \land \operatorname{BreakingUpgrade}(D)\big) \implies \operatorname{MajorBump}(P) \land \operatorname{TightenDownstreamWorkspaceConsumers}(P)$$
  1. *Audit Public Re-Exports & Exposed Types*: Before choosing a SemVer bump for $P$, inspect `lib/*.dart` for `export 'package:...'` directives and public signatures referencing any bumped dependency $D$.
  2. *Check Upstream Changelogs / API Diffs*: Query `get_changelog` / `get_api_diff` via `dart-pubdev-mcp` for every bumped exposed dependency $D$ (especially `0.x` $\to$ `0.y`).
  3. *Propagate Major Bump Across Exposed Tiers*: If $D$ has breaking changes or forces disjoint `0.x` `pubspec.yaml` constraints on consumers, bump $P$ (and any downstream workspace packages exposing $P$ / $D$) to the next **major** version (`2.0.0`), document `- **BREAKING**:` in `CHANGELOG.md`, and tighten downstream workspace `pubspec.yaml` constraints to `^2.0.0`.
* **Workflow Phase Binding**: $\Phi(\text{SCAR-PUB-11}) = \{\text{Target } 15\text{--}20 \ (\text{Archaeology \& Release Planning}),\, \text{Target } 80 \ (\text{land-and-publish})\}$
