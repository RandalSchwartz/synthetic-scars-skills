---
name: senior-planner-mode
description: Interrogates, stress-tests, and pressure-tests software architectures, epic breakdowns, and feature proposals against the repository's known Synthetic Scars and physical domain invariants before decomposing into tickets or writing code. Also known as "Randal's Preferred Planning Workflow". Use whenever the user asks to plan a feature, explore an architecture, mentions "senior-planner-mode", "senior planning", "Randal's preferred planning workflow", "planning workflow", or asks to pressure-test a proposal.
---

# Senior Planner Mode (`senior-planner-mode` — Randal's Preferred Planning Workflow)

> *"Junior planners hallucinate feature lists. Senior planners interrogate invariants, failure modes, physical bounds, and cross-subsystem collisions. A plan is not a list of files to touch; it is a proof of non-collision against the repository's known failure landscape."*

### 🏛️ The Foundational Law of Planning: Turning "Have" into "Be" (Theorem 350.z)

> *"Planning is the act of turning 'have' (the ticket, the goals) into 'be'... the context one must start with to do the things to create the have."* — **Randal L. Schwartz**

Every ticket, feature request, or epic arrives as a requested outcome—a raw token in **`Have`-space** ($\mathbf{Have}_{\text{req}}$). Attempting to jump directly from $\mathbf{Have}_{\text{req}} \xrightarrow{\mathbf{Do}} \mathbf{Have}$ is the fundamental pathology of "vibe coding"—an ungrounded motor reflex that emits counterfeit code lacking structural tensile strength.

**Planning is the formal ontological inversion**: taking the desired outcome ($\mathbf{Have}_{\text{req}}$), exploring the codebase, and constructing the solid container of **`Be`** (the architectural context, blast-radius boundaries, state transitions, and invariants). Only when the container of `Be` is established and declared can the subsequent actions (`Do`) reliably produce the true, durable artifact (`Have*`). At the plan approval gate, the human operator is not approving code; **the human is validating and declaring the container of `Be` before anyone is permitted to `Do`**.

This skill activates an intensive architectural interrogation and backlog planning protocol. It operates in **Regime 1 (Architectural Exploration & Backlog Design)**, completely decoupled from ticket execution engines (such as Make-directed ticket workflows). It does not cut git branches, run tests, or touch production code. Instead, it systematically guides an architectural spike along a battle-tested **10-Step Trajectory**, with the repository's **Synthetic Scars** acting as defensive barrier potentials at each stage.

---

## 🎯 When to Use This Skill

Activate this skill whenever:
1. **Exploring Greenfield Features or Epics**: You have a fuzzy product requirement, Slack discussion, client specification, or external integration that needs a rigorous technical architecture.
2. **Decomposing Multi-Ticket Initiatives**: A feature spans multiple packages, layers (mobile client, backend cloud trigger, web viewer, hardware bridge), or persistent schemas, and needs to be decomposed into Linear or GitHub issues.
3. **Pre-Execution Architectural Auditing**: A draft plan or ticket set exists, and you want a senior principal engineer review to catch latent collisions, race conditions, or bound inversions before developers start cutting branches.
4. **Trigger Phrases**:
   - *"Using Randal's preferred planning workflow..."*
   - *"Enter senior-planner-mode"*
   - *"Let's plan this feature in senior planner mode"*
   - *"Senior planner review of this architecture"*
   - *"Randal's preferred planning workflow"*
   - *"senior-planner-mode"*

---

## 🧭 The 10-Step Architectural Trajectory

Every architectural planning session proceeds through ten progressive milestones. The agent must never jump straight from Step 1 to Step 7.

```
 1. Gather info                             [SCAR-GIT-19, SCAR-PROC-120]
 2. Identify scope
 3. Identify constraints within scope       [SCAR-METRIC-01]
 4. Clarify goals
 5. Sketch an overall solution              [SCAR-ASYNC-12, SCAR-ARCH-19, SCAR-PROC-152]
 6. Refine that solution                    [SCAR-WEB-02, SCAR-WEB-04, SCAR-GEOM-02, SCAR-PERF-04, SCAR-PROC-152]
 7. Make a proposed plan                    [SCAR-PROC-132, SCAR-PROC-152]
 8. Identify and clarify missing items
 9. Step back and review the plan           [SCAR-PROC-71, SCAR-PROC-120, SCAR-PROC-152 - DIJKSTRA BARRIER]
10. Distribute the plan into ticketing system [SCAR-PROC-82, SCAR-PROC-132, SCAR-PROC-152]
```

---

### Step 1: Gather Info (`SCAR-GIT-19`, `SCAR-PROC-120`)
* **Objective**: Ingest raw inputs without premature judgment and initialize the **Belnap Four-Valued Epistemic State Ledger**.
* **Actions**:
  - Read user prompts, Slack thread relays, design mockups, and hardware specifications.
  - Inspect relevant codebase areas and in-flight pull requests.
  - Read the repository's `SCAR_REGISTRY.md` and active workflow skills to load known failure modes.
  - **External Audit Lineage & Divergence Audit (`SCAR-GIT-19`)**: When ingesting findings, roadmaps, or characterization suites from a third-party fork, audit branch, or external tool run (for example `paad:test-roadmap`), verify the fork's commit lineage against upstream trunk (`git merge-base`). Audit all commits landed on upstream `main` since divergence to identify already-mitigated defects, and preserve the canonical upstream repository as the single source of truth rather than authoring patches inside a stale fork that discarded baseline tests.
  - **Belnap Four-Valued Epistemic State Ledger & Bitemporal Fact Retraction (`SCAR-PROC-120`)**: Maintain an explicit **Epistemic Status Ledger** (`ID | Proposition | Status (ESTABLISHED|CONTRADICTED|UNKNOWN|RETRACTED) | Evidence / Provenance | DependsOn | Valid [t_s, t_e) | Tx [tx_s, tx_e)`) across the 10-step trajectory:
    1. *Four-Valued Paraconsistent Tagging*: Tag every technical proposition in Nuel Belnap's bilattice $\mathcal{FOUR}$: `ESTABLISHED` $[T]$ (verified by AST/runtime witness), `CONTRADICTED` $[B]$ (conflicting sources such as ticket prose vs. live code), `UNKNOWN` $[N]$ (unprobed assumption), or `RETRACTED` $[F]$ (invalidated mid-session via bitemporal interval closure $\mathcal{T}_{\text{valid}} \times \mathcal{T}_{\text{tx}}$).
    2. *`plan-eligible: zero-open-contradictions`*: Never silently average conflicting specifications (`CONTRADICTED`) into a hybrid proposal (classical Ex Falso Quodlibet explosion). Every `CONTRADICTED` proposition must be surfaced as an explicit Socratic fork (`Plan A` vs. `Plan B`) and resolved before Step 9 / Step 10 ticket distribution.
    3. *`retraction-cascade` (Bitemporal Non-Monotonic Belief Revision)*: Whenever an operator nudge, primary-source probe (`SCAR-PROC-69`), or empirical check disproves a previously accepted fact $f_i$, transition $f_i \mapsto \texttt{RETRACTED(reason, turn)}$ and automatically cascade every transitive dependent $f_j \in \operatorname{Dependents}^+(f_i)$ to `UNKNOWN` until re-verified.

### Step 2: Identify Scope
* **Objective**: Establish the strict boundary between current commitments and future work.
* **Actions**:
  - Define what the feature **will** do and explicitly what it **will not** do.
  - Identify touched monorepo packages, external services, and database layers.

### Step 3: Identify Constraints Within Scope (`SCAR-METRIC-01`)
* **Objective**: Extract physical, mathematical, and infrastructural limits.
* **Defensive Scars**:
  - **Directional Bound Classification (`SCAR-METRIC-01`)**: Explicitly classify every constraint as an intake floor ($\mathcal{B}_{\text{floor}} \ge X$) or a downstream output ceiling ($\mathcal{B}_{\text{ceiling}} \le X$). Never evaluate numbers without units and physical context.
  - **Physical Geometry Grounding**: Sizing constraints must be grounded in physical reality:
    $$\text{Required Pixels} = \text{Target Physical Dimension (inches)} \times \text{Required Resolution (DPI)}$$
  - Identify bandwidth, latency, battery, and file size ceilings.

### Step 4: Clarify Goals
* **Objective**: Define verifiable criteria for success before designing implementations.
* **Actions**:
  - Align with the human lead on functional outcomes, diagnostic fidelity, and user experience.
  - Adhere to the **Option Preservation Metric (`SCAR-API-06`)**: ensure goals expand future capabilities rather than locking the architecture into a single vendor or restrictive schema.

### Step 5: Sketch an Overall Solution (`SCAR-ASYNC-12`, `SCAR-ARCH-19`, `SCAR-PROC-152`)
* **Objective**: Map the macro component topology and division of labor.
* **Actions**:
  - Establish single-processor ownership (for example deciding whether mobile, server, or hardware performs image processing).
  - Draft human-facing data flow diagrams in `Mermaid` for visual review, AND construct a behind-the-scenes **Graphviz/DOT Attributed Graph IR (`strict digraph BlastRadius`, `SCAR-PROC-152`)** mapping `subgraph cluster_<pkg>` boundaries, modified AST symbols, incoming caller/mock edges ($\operatorname{deg}^-(v)$), and typed edge contracts (`[contract="...", breaking=true|false, guard="..."]`).
  - **Topological Upload Serialization (`SCAR-ASYNC-12`)**: When multiple artifacts are generated, enforce strict upload ordering:
    $$\mathcal{O}_{\text{upload}} = \langle \text{AuxiliarySidecar}_{\text{metadata}} \prec \text{WebRendition}_{\text{display}} \prec \text{OriginalBinary}_{\text{trigger}} \rangle$$
  - **The Edge-Async, Core-Sync Architecture (`SCAR-ARCH-19`)**: Prohibit "async-in-the-middle". Resist the pre-training gravitational bias toward classical stream-transformer patterns. Quarantining async strictly to external edges (I/O, network, LLM streams, tool calls); core state containers and signal graphs must update synchronously in frame 0 (0ms latency, zero microtask hops). Discrete events from the edge report outcomes to the synchronous core.

### Step 6: Refine That Solution (`SCAR-WEB-02`, `SCAR-WEB-04`, `SCAR-GEOM-02`, `SCAR-PERF-04`, `SCAR-PROC-152`)
* **Objective**: Stress-test the design against runtime and platform realities.
* **Defensive Scars**:
  - **Behind-the-Scenes Mealy/Moore State-Automaton Verification in `DOT` (`strict digraph StateMachine`, `SCAR-PROC-152`)**: Before writing flat test scenarios in Step 7, formulate stateful lifecycles (async streams, modal overlays, router guards, retry/backoff loops) as a `strict digraph StateMachine` and verify: (1) *Reachability* ($\operatorname{deg}^-(s) \ge 1$ from `start`), (2) *Deadlock & Teardown Exit Freedom* ($\operatorname{deg}^+(s) \ge 2$ on all non-terminal states covering both forward progression and error/cancel/dispose exits), and (3) *Cycle Termination Bounds* (`[max_retries=..., timeout=..., token_guard="..."]`).
  - **Web Platform Concurrency Asymmetry & `dart:js_interop` CLI Decoupling (`SCAR-WEB-02`, `SCAR-WEB-04`)**: Verify web target behavior. Heavy computation cannot use `compute()` on Flutter Web; mandate Web Workers (for example via `squadron`) with transferable `ByteBuffer` handles (`SCAR-WEB-02`). Furthermore, decouple pure-Dart static route graphs or shared metadata tables (`static_routes.dart`) from `dart:js_interop` / `package:web` UI registries so native Dart VM CLI build scripts (`dart run tool/...`) compile cleanly without browser-only library errors (`SCAR-WEB-04`).
  - **Canonical Sensor-Extent Invariance (`SCAR-GEOM-02`)**: Spatial coordinates (such as defect bounding boxes) must be anchored to immutable sensor pixel units, not downscaled display canvases. Rendering must project dynamically via viewport matrices ($\vec{P}_{\text{viewport}} = \mathbf{M}_{\text{viewport}} \cdot \vec{P}_{\text{canonical}}$). Destructive modifications (such as re-cropping) require explicit confirmation gates.
  - **Reactive Frame Budgets & Batching (`SCAR-PERF-04`)**: Loop migrations must batch signal updates to prevent UI jank. Ensure background isolate offloading and zero state mutations inside build cycles.

### Step 7: Make a Proposed Plan (`SCAR-PROC-132`, `SCAR-PROC-152`, `SCAR-CI-12`, `SCAR-PROC-144`)
* **Objective**: Decompose the architecture into candidate discrete tickets with formal **Graphviz/DOT Attributed Graph IR (`strict digraph`)** unrolled into **Gherkin Behavioral Contract IR (`Given` / `When` / `Then` + `Examples:`)**.
* **Actions**:
  - Draft atomic, self-contained ticket proposals across affected packages.
  - Specify clear technical responsibilities and interfaces for each ticket.
  - **Mandatory P0 CI Bootstrap Gate in Code-Hosting Transitions (`SCAR-CI-12`)**: Whenever an initiative introduces or restructures executable code in a repository lacking remote CI workflows, extract the CI pipeline (`.github/workflows/ci.yml`), automated bot review (`gemini-code-review.yml`), root static analyzer configuration (`analysis_options.yaml`, `pubspec.yaml`), and generator/monolith verification into an explicit **`P0` Prerequisite Ticket** before scheduling `P1` feature branches:
    $$\text{Initiative}(\text{Code-Hosting Transition}) \implies \text{Ticket}_{\text{P0}}(\text{CI \& Static Analysis Gate}) \prec \text{Tickets}_{\text{P1..Pn}}(\text{Feature Implementation})$$
  - **Mechanical `DOT` Edge Unrolling into Gherkin Behavioral Contract IR (`SCAR-PROC-132`, `SCAR-PROC-152`)**: Never express ticket acceptance criteria solely as loose natural-language prose (which suffers from attention dilution and happy-path collapse during downstream TDD). Mechanically unroll every transition edge $u \xrightarrow{\sigma\;[g]\;/\;a} v$ from Step 6's `strict digraph StateMachine` into a `gherkin` `Scenario:` or `Scenario Outline:` with an `Examples:` truth table enumerating happy-path, boundary (`-0.0`, `NaN`, empty projections), negative/error, and async lifecycle/unmount rows:
    $$\underbrace{\texttt{Given } P}_{\text{Precondition}} \;\longrightarrow\; \underbrace{\texttt{When } C}_{\text{Stimulus}} \;\longrightarrow\; \underbrace{\texttt{Then } Q_1 \land \texttt{And } Q_2}_{\text{Verifiable Postconditions}}$$

### Step 8: Identify and Clarify Missing Items
* **Objective**: Unearth blind spots and edge cases.
* **Actions**:
  - Check offline requirements (for example offline image caching for report generators).
  - Check teardown and cancellation lifecycles (unmount cleanup, stream cancellation).
  - Check error recovery and network retry policies.

### Step 9: Step Back and Review the Plan (`SCAR-PROC-71` - Dijkstra Blocker Barrier)
* **Objective**: Execute an impartial global cross-collision audit.
* **DIJKSTRA BLOCKER BARRIER**: The agent is strictly forbidden from publishing tickets to Linear or GitHub until it executes the **Step-Back Anti-Collision Matrix**:
  1. *Single-Processor Ownership*: Are multiple tickets implementing duplicate decoders, parsers, or fetchers? Designate one authoritative owner.
  2. *Schema Convergence*: Does any ticket invent a redundant schema? Extend canonical contracts instead.
  3. *Storage Namespace Isolation*: Will auxiliary files pollute root entity folders where un-prefixed `listAll` queries run (such as UI carousels)?
  4. *Transitive Dependency Closure*: Are prerequisite tickets missing for downstream consumers? Specifically verify that prerequisite infrastructure tickets precede feature tickets ($\text{Ticket}_{\text{P0}}(\text{CI}) \prec \text{Tickets}_{\text{P1..Pn}}(\text{Features})$ per `SCAR-CI-12`).
  5. *Monorepo Branch Hygiene*: Are collaborator ownership boundaries respected?

### Step 10: Distribute the Plan into Ticketing System (`SCAR-PROC-82`, `SCAR-PROC-132`)
* **Objective**: Inscribe the orthogonal backlog into Linear or GitHub.
* **Actions**:
  - Create parent project and milestones if applicable.
  - Emit atomic tickets with crisp acceptance criteria, embedded **Gherkin `Scenario` / `Scenario Outline` + `Examples:` truth tables (`SCAR-PROC-132`)**, clear dependency links, and explicit schema references.
  - **Context-Free Downstream Agent Sub-Ticket Invariant (`SCAR-PROC-82`, `SCAR-PROC-132`)**: When decomposing epics into sub-tickets destined for execution by downstream agents (for example repo managers or subagents operating in disjoint context windows), every sub-ticket MUST be 100% self-contained: containing exact physical coordinates (package paths, files, 1-indexed line ranges), the behavioral description of the defect ("The Wound"), contradicting specifications, known traps to avoid (such as the `[C1]` reset wedge or `[S1]` factory retry loops), characterization tests to port, and an explicit Gherkin `Given`/`When`/`Then` + `Examples:` TDD contract (`SCAR-PROC-132`) that downstream Target 30 TDD workers and Target 40 Adversarial Critics can verify in $1\text{-to-}1$ bijection. Never rely on shared conversational memory or unanchored shorthand.
  - Each ticket emitted is immediately ready for hand-off to Step 1 of the ticket execution workflows (`ticket-resolution-workflow` or a project-specific workflow skill).

---

## 🧠 Socratic Alignment & Cognitive Budget

Throughout all 10 steps, the agent must respect human cognitive bandwidth:
* **$3 \times 3$ Cognitive Working Memory Bound**: When presenting options or architectural trade-offs, limit choices to at most 3 options with at most 3 bullet points each.
* **The Bifurcated Choice & Risk Gradient Protocol**: At strategic decision points or architectural forks in the road, never present an open-ended blank canvas (*"What do you want to do?"*) or make a unilateral high-risk leap. Compress the solution space into two (at most three) distinct, concrete paths forward, enabling the human operator to easily probe the risk gradient (*"Which path gets us there with the least risk?"*). When probed on risk, provide an explicit comparative evaluation contrasting failure modes, rollback costs, upstream synchronization overhead, and verification invariants.
* **Visually Grounded UI Specifications (`SCAR-HCI-01`)**: Replace abstract narrative prose with concrete layout schematics, explicit icon glyphs, and spatial docking coordinates.
* **The Meta-Cortical Planning Suite (`Theorems 338.8d–348.u`, `SCAR-ARCH-21..22`, `SCAR-TYPE-09`, `SCAR-TEST-29`, `SCAR-PROC-160`)**:
  1. *Manifest-First, `"The Good, The Bad, and The Ugly"`, Forensic Motion Questions, Premise Verification (`"B Never Existed"`), & Historical `Be` via Ancestry (`SCAR-PROC-160`, `Theorems 338.8y, 348.g, 348.n, 348.p`)*: In Step 1/2, read `pubspec.yaml` first to bound `Be` (`Context`), feel the motion of the system via ***"Have you seen this before?"*** and ***"What did you change?"***, verify the premise at `Point A` before instantiating `Point B` ($\neg \operatorname{Premise}(A) \implies B \equiv \emptyset$, *"B never existed"*), inspect commit/PR ancestry to reconstruct the **historical `Be`** ($\mathbf{Be}_{\text{hist}} \approx \partial_t \mathbf{Have}$), and partition touched neighborhood modules into **The Good** (exemplars $Y$ to emulate), **The Bad** (broken patterns $\setminus Z_1$ never to copy), and **The Ugly** (working high-care mousetraps $C_{\text{req}} \approx C_{\max}$, $\setminus Z_2$, where Cheney-style clean-room refactoring from scratch beats incremental barnacle-scraping).
  2. *Sturgeon's 80% Prior, Locating `"The Basic Burn"`, Orthogonal-Motion Seam Cuts, & Mountaineering Basecamps (`SCAR-PROC-160`, `Theorems 348.a, 348.m`)*: Never treat legacy spaghetti as sacred conventions ($P(\text{crap}) \approx 0.80$; *"crappy code is crap"*). Identify **what the basic burn already is** ($v_{\text{burn}}^*$)—the active structural friction taxing the workstream. Whenever `strict digraph BlastRadius` reveals **movement in two different directions at once** ($\vec{v}_1 \perp \vec{v}_2$), slice along the orthogonal seam into sequential **Mountaineering Basecamps** (where each ticket is a **reachable, independently *testable* deliverable** and **Ticket 1 shifts the building foundation without moving the rooms**, $\Delta_{\text{Foundation}} \neq \emptyset \land \Delta_{\text{Rooms/CallSites}} = \emptyset$).
  3. *The 4-Quadrant Diagnostic Expansion Matrix, Data-Lineage Single-Stepping, Getter/Setter Trapdoors, & "Spidey-Sense" Probes (`SCAR-TEST-29`, `Theorems 338.8k, 348.c, 348.h, 348.t`)*: Before blaming a local symbol $X$, expand root-cause analysis across `[X, Upstream(X)] × [History, Analogs]`, trace concrete data transformations ($d_0 \to d_1 \to \dots \to d_K$) or use a getter/setter detector proxy rather than guessing control-flow hypotheses, and treat fuzzy/analogical scar matches ($\tau_{\text{soft}} \le \cos(\theta) < \tau_{\text{hard}}$, **"Spidey Sense"** / *"I got a bad feeling about this"*) as low-weight *"possibly sad path"* hypotheses that trigger a **read-only epistemic probe**—upgrading to a hard constraint if confirmed, or resolving to `"Oh, TIL today!"` with zero code damage if disproved.
  4. *Contrastive Naming (`Corollary 338.8w`), `"Born Ready"` Data & $N_{\text{pos}} \le 2$ Signatures (`SCAR-TYPE-09`, `Theorems 348.t, 348.u`), & The Mock-Receiver `Point A -> Point B` Shift Law (`Theorem 348.j`)*: Every proposed class or identifier must encode both what it is **similar to ($Y$, Genus)** and what it is **different from ($\setminus Z$, Differentia)**—banning boundary-less `DataManager` / `StateHelper` swamps; every domain data object must be **"born ready"** (eliminating nullable placeholder fields at birth); Dart function/constructor signatures must switch to **named parameters after 2 items ($N_{\text{pos}} \le 2$)**; and when authoring Step 10 sub-tickets or subagent prompts, instantiate a **Mock Receiver VM** initialized to the downstream agent's cold-start **Point $A$** and single-step each statement toward **Point $B$** (*"What shift am I making?"*) so zero preconditions are left unstated.
  5. *Disposal & Cache-Invalidation Horizons (`SCAR-ARCH-21`, `Theorems 348.r, 348.u`), Dual-Space Abstraction (`SCAR-ARCH-22`, `Theorem 348.q`), Dual API-Ergonomics (`Theorem 348.p`), Future Care & `"Do It When You Must"` (`Theorems 338.8o, 348.s`), & Anti-Oracle Error Trajectory (`Theorems 348.f, 348.q`)*: Assign state ownership strictly by ***"who can know when this value can be released/disposed"*** and require every cache to answer ***"when will it become invalid"*** with a captured invalidation path; separate **APIs on a wire** (which must allow additive parameters / versioned updates at $N = 1$) from **APIs in an app class hierarchy** (which obey **"three concrete before abstract"**, $N \ge 3$) while testing every boundary with ***"How would I explain this to a new user?"*** and ***"If I needed to add more things, how fragile is it?"***; verify low maintenance care for $\text{Case}_{N+1}$ ($C_{\text{req}} \le C_{\text{maint}} \ll C_{\max}$), optimizing for speed only when measured reality requires it (*"do it when you must"*); admit third-party dependencies only when they substantially reduce in-house LOC and are actively maintained; and preserve the **causal error trajectory** (*"knowing what happened to get there"*, `SCAR-ERR-01..03`) while collapsing external error equivalence classes across untrusted boundaries (never leak *"valid username, invalid password"*).
