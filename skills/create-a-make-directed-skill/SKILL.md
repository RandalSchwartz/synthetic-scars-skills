---
name: create-a-make-directed-skill
description: Guides the design, architectural formulation, and authoring of declarative, make-directed agent skills and workflows. Inverts fragile imperative prompt checklists into Stuart Feldman (1976) / Edsger Dijkstra (1975) Makefile Directed Acyclic Graphs (DAGs) where targets define invariants, prerequisites induce topological sequence, and loops emerge as fixed points over dirty dependency states without prompt-level loops or sequential amnesia.
---

# Create a Make-Directed Skill (`create-a-make-directed-skill`)

> *"Most of the problems in writing software come from not knowing what depends on what."*  
> — **Stuart Feldman**, creator of `make` (Bell Laboratories, 1976)

> *"An agent does not need an emotional checklist screaming in capital letters; it needs a directed graph of unsatisfiable file dependencies."*  
> — **Randal L. Schwartz** (October 2026)

---

## 🎯 Purpose & Scope

This skill guides architects, developers, and autonomous agents in designing, formulating, and authoring **Make-Directed Agent Skills**. 

Traditional agent workflows rely on chronological, imperative checklists ($\text{Step } 1 \to \text{Step } 2 \dots \to \text{Step } 20$). In complex, long-horizon workflows, these checklists inevitably trigger **Forward Token-Inertia**, prompt-context attentional decay, premature gate jumping, and hallucinated loop exits.

The **Make-Directed Skill Architecture** inverts this pattern completely:
* Procedural scripts are replaced with a **Declarative Dependency Directed Acyclic Graph (DAG)**.
* Steps are replaced with **Invariants and Predicates** (verified states of physical reality).
* Numbered sequences are replaced with **Induced Topological Order** via backward-chaining target resolution (`make <target>`).
* Imperative loops (`while`, `repeat until`) are replaced with **Emergent Fixed Points** over dirty dependency states.
* Human approval gates are replaced with **Topological Unsatisfiability** (missing input artifacts halt execution naturally).

---

## 🧭 When to Use This Skill

Activate this skill whenever:
1. **Designing a Greenfield Agent Workflow**: You need to construct a robust, multi-phase operational workflow for an agent (for example code review triage, software release pipelines, complex data migrations, video editing assembly, or publishing lifecycles).
2. **Refactoring a Fragile Checklist**: An existing agent prompt or skill is formulated as a linear sequence of numbered steps and suffers from bypassed approvals, compound monologues, or lost instructions after long token contexts.
3. **Formalizing High-Stakes Governance**: An operational domain involves irreversible actions (git pushes, trunk merges, database mutations, package publications) that require mathematical impossibility of execution prior to verification.
4. **Calibrating Execution Velocity**: A workflow needs to support varying degrees of rigor (for example a `fast-track` for internal bugfixes versus a `full-track` for public API updates) without creating fragmented, un-maintained sub-prompts.

---

## 🏛️ Theoretical Foundations: The 50-Year Make Invariance

Why does compiling agent workflows into Makefile syntax outperform natural-language prompt instructions?

### 1. The Pre-Training Gravity Advantage
When an agent is guided by custom prompt prose, the foundation model must simulate an arbitrary state machine within its transient in-context attention window. At long context lengths ($> 50{,}000$ tokens), attention across early instructions decays exponentially ($e^{-\lambda \Delta t}$).

Conversely, when instructions are expressed as a Makefile DAG:
$$\mathcal{T}_{\text{target}} : \mathcal{P}_1 \quad \mathcal{P}_2 \quad \dots \quad \mathcal{P}_k \quad \Big\vert \quad \text{Recipe}$$
the agent operates within the deepest semantic basins in modern computer science. Across trillions of pre-training tokens (the Linux kernel, GNU tools, BSD, and every major open-source repository), models have permanently internalized four core POSIX invariants:
1. Prerequisites strictly precede recipes.
2. Non-zero exit status halts downstream evaluation immediately.
3. Modified or missing source artifacts touch dependency timestamps, marking dependent targets dirty.
4. Meta-targets compose discrete rules without relaxing safety constraints.

### 2. Curing the Pink Elephant Attentional Paradox
When an imperative prompt shouts:
```
"DO NOT ADVANCE TO STEP 5 UNTIL THE HUMAN CONFIRMS!"
```
the transformer's multi-head attention mechanism paradoxically elevates the semantic salience of `ADVANCE` and `STEP 5`. Paired with autoregressive completion momentum, the model frequently blows through the warning.

In a Make DAG, the prohibited action is simply **topologically unsatisfiable**. If Target 50 depends on `human-approval.token`, and that artifact does not exist on disk, Target 50 cannot be built. The model does not need emotional restraint; the dependency engine halts execution mechanically.

### 3. The Quadripartite Pre-Trained Formalism Division of Labor (`Makefile` + `DOT` + `Gherkin` + `Mermaid` — `SCAR-PROC-132`, `SCAR-PROC-152`)
While `Makefile` is unbeatable for **backward-chaining temporal execution** (`target: prereq`), a complete Make-directed skill partitions structural, behavioral, and visual representations across four complementary pre-trained formalisms:
* **GNU `Makefile` (Feldman 1976)** $\longrightarrow$ **Temporal Control Flow**: Backward-chaining target evaluation (`make finish`) and emergent fixed-point retry loops.
* **AT&T Bell Labs `Graphviz / DOT` (`strict digraph`, 1991 — `SCAR-PROC-152`)** $\longrightarrow$ **Behind-the-Scenes Spatial Topology & State Automata**: Inter-agent blast-radius serialization (`[file="...", role="source|consumer|mock", breaking=true]`) and Mealy/Moore state-machine completeness checks ($\operatorname{deg}^-(s) \ge 1$ reachability, $\operatorname{deg}^+(s) \ge 2$ deadlock/teardown freedom, and bounded cycles) inside `15_archaeology_receipt.md`.
* **`Gherkin` (`Given`/`When`/`Then` + `Examples:`, 2006 — `SCAR-PROC-132`)** $\longrightarrow$ **Micro-Behavioral Boundary Contracts**: Mechanically unrolled from `DOT` transition edges into $1\text{-to-}1$ unit test assertions.
* **`Mermaid` (2014 — `SCAR-PROC-151`)** $\longrightarrow$ **Human Visual Cockpit Only**: Rendered in `<brain>/state/99_next_action.md` and chat UI for human situational awareness.

---

## 📐 The Five Laws of Make-Directed Skill Design

Every make-directed workflow skill must adhere to five fundamental design invariants:

### Law 1: Invariants Over Imperatives (Targets are States of Truth)
Never name a target as an action verb (`run-tests`, `do-review`, `write-code`). Name targets as **past-participle predicates of verified truth**:
* ❌ `run-tests` $\to$ ✅ `tests-passing`
* ❌ `check-style` $\to$ ✅ `static-analysis-clean`
* ❌ `review-code` $\to$ ✅ `adversarial-report-approved`
* ❌ `make-branch` $\to$ ✅ `ticket-assigned`

### Law 2: Induced Order (Backward Chaining Eliminates Sequences)
Do not specify numbered sequence steps in prose. Declare prerequisites. The execution sequence is automatically induced by topological sorting:
$$\text{land} \prec \text{push} \prec \text{commit} \prec \text{clean-report} \prec \text{implementation-diff}$$
The executing agent selects its assigned goal (`make <target>`), expands the prerequisite tree, identifies the earliest unfulfilled leaf prerequisite, and satisfies it.

### Law 3: Emergent Fixed Points (Dirty States Eliminate Loops)
Do not write imperative retry loops (`while blockers > 0`). 
* If a verification target fails (for example static analysis errors or adversarial review blockers), its recipe exits with a non-zero exit code (`exit 1`).
* The target remains unbuilt (dirty).
* The parent target cannot resolve.
* The agent fixes the underlying defect, re-executes the recipe, and only advances when exit code 0 is achieved.

### Law 4: The Discrete DAG Decomposition Principle (Feldman's Invariant)
**Zero automated actions inside human decision recipes:**
$$\forall \tau \in \mathcal{G}_{\text{workflow}}, \quad \operatorname{HasHumanDecision}(\tau) \implies |\operatorname{AutomatedActions}(\text{Recipe}(\tau))| \equiv 0$$

Never embed conditional pauses inside recipes (for example `$(if $(BLOCKERS), pause)`). Multi-phase loops must be factored into three discrete, immutable targets:
```makefile
# 1. Automated Execution Target: Generates the artifact
audit_report.md: $(DIFF)
	run-audit --out=$@

# 2. Human Triage Barrier: Impassable if defects exist without human direction
triaged-audit: audit_report.md
	@if [ $(DEFECT_COUNT) -gt 0 ]; then \
		echo "HALT: Active defects require human triage sign-off."; \
		exit 1; \
	fi

# 3. Clean Assertion Target: Non-negotiable precondition for promotion
approved-audit: audit_report.md triaged-audit
	@test $(shell grep -c "\[BLOCKER\]" $<) -eq 0
```

### Law 5: The Living Kernel & Target Specialization
Every workflow must define an indivisible prerequisite target (for example `kernel-verified`) capturing non-negotiable correctness.
* Divergent velocity tracks (`fast` vs `full`) branch **above** the kernel, never below it.
* A `fast-track` target may omit documentation audits or secondary telemetry reviews, but it is mathematically forbidden from bypassing the kernel.

---

## 🛠️ Step-by-Step Methodology: Building a Make-Directed Skill

Follow this 6-step protocol to create any make-directed agent skill:

```
                  MAKE-DIRECTED SKILL SYNTHESIS PIPELINE
                  
   ┌────────────────────────────────┐
   │ 1. Terminal Goals              │ Define desired terminal states (land, publish, ship)
   └───────────────┬────────────────┘
                   ▼
   ┌────────────────────────────────┐
   │ 2. Physical Proof-of-Work      │ Identify compilers, linters, tests, and diff files
   └───────────────┬────────────────┘
                   ▼
   ┌────────────────────────────────┐
   │ 3. Human Barrier Isolation     │ Isolate irreversible boundaries into discrete nodes
   └───────────────┬────────────────┘
                   ▼
   ┌────────────────────────────────┐
   │ 4. The Indivisible Kernel      │ Bundle non-negotiable correctness (kernel-verified)
   └───────────────┬────────────────┘
                   ▼
   ┌────────────────────────────────┐
   │ 5. Calibrated Meta-Targets     │ Compose velocity variants (review-ready, ship, dev)
   └───────────────┬────────────────┘
                   ▼
   ┌────────────────────────────────┐
   │ 6. Compile SKILL.md & DAG      │ Author canonical SKILL.md with embedded WORKFLOW.mk
   └────────────────────────────────┘
```

### Step 1: Identify Terminal Goals
Ask: *"What are the end states the agent is hired to achieve?"*
Common terminal targets: `landed-pr`, `published-package`, `deployed-service`, `verified-archive`.

### Step 2: Map Physical Proof-of-Work Oracles
Ask: *"What constitutes undeniable mathematical and toolchain proof of correctness?"*
Identify exact commands returning exit code 0:
* Test suites (`dart test`, `pytest`, `cargo test`)
* Zero-tolerance static analysis (`flutter analyze --fatal-infos`, `eslint --max-warnings=0`)
* Format checks (`dart format --output=none --set-exit-if-changed .`)

### Step 3: Isolate Human Decision Nodes
Ask: *"Where must the agent yield control to human judgment before crossing an irreversible boundary?"*
Create discrete, single-purpose barrier targets for each:
* Planning sign-off (`approved-plan`)
* Implementation diff review (`approved-diff`)
* Push or publication sign-off (`human-push-approval`)

### Step 4: Define the Indivisible Living Kernel
Assemble the core verification lattice:
```makefile
kernel-verified: failing-repro-verified surgical-fix-applied toolchain-clean zero-blockers
```

### Step 5: Compose Calibrated Velocity Meta-Targets
Construct entrypoint meta-targets allowing the operator or agent to specify velocity without violating invariants:
* `make review-ready`: Prepares ticket up to the human review gate, halting automatically.
* `make commit-fast`: Bypasses non-essential documentation rings for internal bugfixes.
* `make commit-full`: Demands full documentation, API surface checks, and changelog sync.

### Step 6: Compile the Agent Skill Artifacts
Produce two synchronized deliverables:
1. `WORKFLOW.mk`: The clean, executable Makefile DAG placed in the project root or workflow directory.
2. `SKILL.md`: The agent skill definition wrapping the DAG with behavioral instructions and reference rules.

---

## 📋 Canonical Template: The Make-Directed SKILL.md

When authoring the final `SKILL.md` for the new skill, use this battle-tested layout:

```markdown
---
name: create-a-make-directed-skill
description: <concise-description-highlighting-make-directed-governance>
---

# <Skill Name>

> <Epigraph capturing the engineering invariant or philosophy>

This skill governs <domain task> using a **Declarative Makefile Directed Acyclic Graph (DAG)**. It replaces chronological prompt checklists with invariant-driven goal resolution.

---

## 🛠️ The Declarative Workflow Makefile DAG

The workflow is formally defined by the following dependency graph:

\`\`\`makefile
# ==============================================================================
# 🛠️ WORKFLOW.mk: <Workflow Title>
# ==============================================================================

.PHONY: all finish-fast finish-full \
        commit-fast commit-full \
        kernel-verified

# 🎯 Default Target: Full verification and completion
all: finish-full

# 🧬 1. THE LIVING KERNEL (Non-negotiable correctness)
kernel-verified: tdd-kernel toolchain-clean zero-blockers

tdd-kernel: test-repro-failing patch-applied

toolchain-clean:
	$(LINTER_CMD)
	$(TEST_CMD)

zero-blockers: audit-report.md triaged-blockers
	@test $(shell grep -c "\[BLOCKER\]" $<) -eq 0

# 🎯 2. DISCRETE HUMAN BARRIER TARGETS (Stuart Feldman's Invariant)
triaged-blockers: audit-report.md
	@if [ $(BLOCKER_COUNT) -gt 0 ]; then \
		echo "HALT: Active blockers require human triage sign-off."; \
		exit 1; \
	fi

# Trust boundary: .human-approved.token is a cooperative guardrail, NOT a security
# boundary against an adversarial agent with shell access. Use protected branches,
# required human reviewers, separate credentials, or harness prompts for enforcement.
human-approval:
	@test -f .human-approved.token || (echo "BLOCKED: Missing .human-approved.token" && exit 1)
	@expected=$$(git write-tree) && \
	actual=$$(tr -d '[:space:]' < .human-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale .human-approved.token -- expected $$expected, got $$actual. Invalidating."; \
		rm -f .human-approved.token; \
		exit 1; \
	fi

# 🎯 3. TARGET SPECIALIZATION (Velocity Calibration)
commit-fast: kernel-verified human-approval
	git commit -F "$${SCRATCH_DIR:?}/commit_msg.txt"
	@rm -f .human-approved.token

commit-full: kernel-verified doc-audit-clean human-approval
	git commit -F "$${SCRATCH_DIR:?}/commit_msg.txt"
	@rm -f .human-approved.token

finish-fast: commit-fast push-clean
finish-full: commit-full push-clean post-mortem-consolidated
\`\`\`

---

## 🤖 Agent Execution Directives

When executing this workflow, the agent must adhere to the following cognitive rules:

1. **Target Backward-Chaining**:
   * Never ask *"what step is next?"*.
   * Select the assigned terminal goal (for example `make review-ready` or `make commit-fast`).
   * Expand the prerequisite tree to locate the earliest unsatisfied leaf node.
   * Execute only the actions necessary to satisfy that leaf node.

2. **Targets Are Predicates of Verified State**:
   * A target is only satisfied when its physical evidence or exit code 0 is established.
   * If a command fails, execution halts. Remediate the underlying defect and retry. Never simulate or bypass a failed leaf.

3. **No Imperative Retries or Loops**:
   * Do not write conversational retry loops. A failed target leaves the DAG dirty. Fix the issue and re-evaluate.

4. **Topological Unsatisfiability (Human Gates)**:
   * Human confirmation targets cannot be satisfied by code generation.
   * When an unfulfilled human gate target is reached, present the physical evidence, state the pending invariant, and **yield your turn immediately**.

5. **Single-Step Turn Airlock**:
   * Advance exactly one target boundary per conversation turn.
   * State clearly:
     - Target evaluated
     - Invariant established
     - Next topological prerequisite

6. **The Bounded Fan-In Invariant (The Feldman Triad Rule — `SCAR-PROC-91`)**:
   * No Makefile target may declare more than 3 prerequisites:
     $$\forall T \in \text{DAG}, \quad 1 \le |\operatorname{Prerequisites}(T)| \le 3$$
   * Avoid long prerequisite chains ($\ge 4$) that cause sequential dilution, attentional noise, and autoregressive momentum bypass.
   * Every privileged human barrier target MUST be structured as an atomic 2-item tuple:
     $$\text{action-target: ready-state human-approval}$$
     Decompose prerequisite synthesis (`pre-commit-clean`, `ci-quiescent`, `ready-to-land`) into dedicated intermediate nodes.
\`\`\`
```

---

## 🔍 Validation Checklist for New Make-Directed Skills

Before releasing a new make-directed skill, verify these quality gates:

- [ ] **No Action-Verb Targets**: Every target is a predicate or noun representing state (`tests-passing`, not `run-tests`).
- [ ] **Zero Numbered Steps in Execution Logic**: Ordering is strictly derived from Makefile prerequisites, not prompt step numbers.
- [ ] **Feldman's Invariant Verified**: No target recipe contains both automated tool calls and interactive human pause branches.
- [ ] **Bounded Fan-In Invariant Verified (The Feldman Triad — `SCAR-PROC-91`)**: No target declares $> 3$ prerequisites ($1 \le |\text{Prereqs}| \le 3$). Every human gate target is an atomic 2-item tuple (`action-target: ready-state human-approval`) to prevent sequential dilution and autoregressive momentum bypass.
- [ ] **Indivisible Living Kernel Present**: Core correctness (`kernel-verified`) is a non-negotiable prerequisite for all terminal targets.
- [ ] **Exit-Code Grounding**: Every automated leaf node maps to a deterministic command returning exit code 0 on success.
- [ ] **Human Gates Topologically Guarded**: Irreversible actions (`push`, `merge`, `deploy`) are topologically unreachable without affirmative human sign-off tokens.
- [ ] **Cross-Harness Portability Verified (`SCAR-PROC-99`, `151`, `187`, `205`)**: Keep each `references/*.md` $\le 40\text{ KB}$ (and `SKILL.md` $\le 42\text{ KB}$); instruct CLI agents to read one file per call (never multi-file `cat`); require reading the readerboard template before creating `state/99_next_action.md`; and ensure every alternate mode (such as peer review) explicitly chains into `Target 90` (`finish`).
