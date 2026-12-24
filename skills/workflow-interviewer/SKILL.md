---
name: workflow-interviewer
description: Conducts a structured 6-probe Socratic interview to extract a repository's engineering physics, immutable invariants, public API boundaries, and irreversible action boundaries, compiling them into a battle-hardened Declarative Makefile DAG (WORKFLOW.mk) and companion agent skill. Use when onboarding an agent to a new repository, bootstrapping a project's autonomous workflow, or formalizing team engineering guidelines.
---

# Workflow Interviewer: The Sourdough Starter Protocol (`workflow-interviewer`)

> *"You don't bake sourdough with sterile flour; you need a living culture cultivated over generations. You don't onboard an autonomous agent with blank prompts; you need a self-defending declarative DAG primed with historical scar tissue."*

This skill provides an interactive, Socratic interview protocol designed to bootstrap, audit, and formalize an autonomous AI agent workflow for any codebase. It eliminates the **Ritualistic Checklist Fallacy (`SCAR-REVIEW-05`)** by compiling human engineering wisdom into a **Declarative Dependency Directed Acyclic Graph (DAG)** modeled on Stuart Feldman's GNU Make (1976, 1979) and Edsger Dijkstra's Guarded Commands (1975).

---

## 🎯 When to Use This Skill

Activate this skill whenever:
1. **Bootstrapping a New Repository**: You are introducing an autonomous AI coding agent into a greenfield or legacy codebase and need a robust, bespoke engineering workflow.
2. **Upgrading an Imperative Checklist**: An existing agent workflow is currently written as a linear list of steps ($\text{Step } 1 \to \text{Step } 2 \dots$) and suffers from premature commits, skipped reviews, or conversational amnesia.
3. **Formalizing Team Invariants & Nociception**: A software engineering team has experienced production outages or reviewer friction and wishes to codify its hard-won defensive invariants into machine-enforceable barrier potentials.

---

## 🧭 The 6 Socratic Interview Probes

The agent conducts an interactive interview with the human lead architect or repository owner. Rather than asking vague, open-ended questions (*"How do you want me to work?"*), the agent presents six razor-sharp Socratic probes that uncover the repository's underlying engineering physics:

### Probe 1: The Irreversible Action Boundary (Terminal Gates)
> *"What actions in this repository cannot be undone by a simple local `git reset --hard`?"*

* **Objective**: Identify all irreversible, public, or high-blast-radius operations that require non-negotiable human confirmation gates and prerequisite locks.
* **Exploration Targets**:
  - Pushing commits or branches to remote forge (`git push origin HEAD`, force pushes).
  - Merging pull requests into protected trunk (`gh pr merge --squash`, fast-forward merges).
  - Mutating persistent schema or production state (database migrations, Firestore rules, IAM policies).
  - Deploying artifacts to staging or production environments (web hosting, Docker registries, Kubernetes clusters).
  - Publishing public packages to upstream package managers (`npm publish`, `pub publish`, `cargo publish`).
  - Pinging human clients, external stakeholders, or public communication channels.
* **Compilation Artifact**: Defines terminal Makefile targets (`land:`, `push:`, `deploy:`, `publish:`) with mandatory prerequisite locks (`human-push-approval`, `approved-adversarial-report`, `ci-remote-green`).

---

### Probe 2: The Proof-of-Work Oracles (Deterministic CI Gates)
> *"What constitutes undeniable mathematical and toolchain proof that code works correctly in this codebase?"*

* **Objective**: Formulate the exact deterministic commands, compilers, linters, and test runners that establish ground truth.
* **Exploration Targets**:
  - Compilers and type checkers with zero-tolerance flags (`flutter analyze --fatal-infos`, `tsc --noEmit`, `cargo check --all-targets`).
  - Monorepo syntax and formatting formatters (`dart format --output=none --set-exit-if-changed .`, `prettier --check .`, `cargo fmt --check`).
  - Unit, widget, headless VM, and integration test runners (`flutter test --coverage`, `pytest -v`, `vitest run`).
  - Non-Degenerate Test Fixture Invariants (`SCAR-GEOM-01`): Ensuring tests assert behavior under non-unitary scale factors ($\text{extent} \neq \text{canvasSize}$) and non-zero rotations ($\theta \neq 0$) rather than degenerate collapsed identity states ($100 \times 100$ on $100 \times 100$).
* **Compilation Artifact**: Defines prerequisite targets (`clean-static-analysis:`, `tdd-tests-passing:`, `format-checked:`) with zero-tolerance recipes.

---

### Probe 3: The Domain Wound Inventory (Workbench Scar Tissue)
> *"Where has this team or codebase bled before? What subtle traps, concurrency race conditions, memory leaks, or framework quirks have caused production outages?"*

* **Objective**: Extract historical failure modes to construct the repository's immune system before code is written.
* **Exploration Targets**:
  - Concurrency and async lifecycles (async-gap unmount exceptions, un-awaited futures, stream subscription leaks).
  - Retained rendering and invalidation desynchronization (`CustomPainter.shouldRepaint` omission, `StatefulWidget` key mismatches).
  - Gesture stream allocation churn (allocating collections inside 60 Hz to 120 Hz drag loops).
  - Dynamic type and subtyping traps (function callback arity inversion, dynamic JSON deserialization drift).
  - Linter parameter count thresholds ($\ge 7$ arguments) and aggregate context bundling.
* **Compilation Artifact**: Defines the six pillars of the un-primed Adversarial Critic audit (`adversarial-review:`) and seeds initial 3-part synthetic scars (`The Wound`, `The Trap`, `The Permanent Reflex`).

---

### Probe 4: The Cognitive Cockpit Budget (Human Attention & Accessibility)
> *"When must the agent stop and yield control to human judgment? How should verification evidence be formatted to minimize human cognitive fatigue?"*

* **Objective**: Structure human-agent collaboration to preserve human cognitive energy and accommodate neurological differences (such as aphantasia).
* **Exploration Targets**:
  - Pre-work planning checkpoints (stopping before authoring code to review implementation plans).
  - Post-implementation diff inspections (stopping before staging or committing code).
  - Post-push freeze gates (`SCAR-PROC-05`, `SCAR-REVIEW-04`): Halting the agent immediately upon `git push` while CI runs and review bots evaluate the diff, conserving token spend.
  - Visually Grounded UI Verification (`SCAR-HCI-01` — "The Special for Randal Rule"): Replacing abstract prose descriptions with concrete physical glyphs (`Icons.crop_square`), spatial docking coordinates, hover tooltips, and rendered ASCII/SVG layout schematics for operators with aphantasia.
  - Cognitive Working Memory Bounds ($3 \times 3$ chunking): Limiting speculative options to at most 3 choices with at most 3 bullet points each.
* **Compilation Artifact**: Defines human pause gates (`human-plan-approval:`, `human-commit-approval:`, `human-push-approval:`, `human-landing-approval:`) and visual verification standards.

---

### Probe 5: Quarantine Zones & Ephemeral Hygiene (Workspace Isolation)
> *"What files, directories, environments, or branches must NEVER be touched, polluted, or committed by an autonomous agent?"*

* **Objective**: Guard against out-of-scope modifications, untracked repository pollution, and multi-agent resource collisions.
* **Exploration Targets**:
  - Ephemeral Workspace Isolation (`SCAR-PROC-21`): Ensuring temporary scripts, PR bodies, and commit drafts are housed strictly in out-of-tree runtime storage (`<appDataDir>/brain/<conversation_id>/scratch/`), never inside `<project_root>/scratch/`.
  - Collaborator Branch Boundaries (`SCAR-PROC-11`): Forbidding the agent from modifying, claiming, or triaging branches authored by peer collaborators unless explicitly requested.
  - Production secrets, unpinned SDKs (`puro use -g`), environment variables, and un-sandboxed execution.
* **Compilation Artifact**: Defines `STRICT GATEKEEPER RULES` at the head of the workflow skill and clean workbench verification routines (`pristine-workbench:`).

---

### Probe 6: The API Diamond & Perpetual Maintenance Boundary (Option Preservation & Surface Area Invariant)
> *"What public API surfaces, contracts, or schemas exist in this repository, and how do we ensure any enhancement is treated as a permanent commitment forever?"*

* **Objective**: Guard against careless API accretion, premature feature exposure, and the Zero-Cost Maintenance Fallacy (`SCAR-API-06`).
* **Exploration Targets**:
  - The Schwartz Expansion/Preservation Metric: Auditing proposed enhancements against *"Does it open up more solutions for more problems?"* versus *"Does it restrict us from future expansions?"*
  - Core Invariant Spine vs Compositional Periphery: Keeping core class interfaces minimal and orthogonal, directing extensions, adapters, and decorators to the periphery.
  - Hyrum's Law boundaries and SemVer breaking change policies (`pub.dev`, `npm`, REST/GraphQL endpoints).
  - Mutually exclusive parameter prohibition and compile-time lint enforcement.
* **Compilation Artifact**: Enforces the API Diamond Invariant in the planning gate (`approved-plan:`) and adds an explicit API surface impact audit to the Adversarial Critic's 6-pillar rubric (`adversarial-review:`).

---

## 🛠️ The Compiled Output Deliverables

Upon completing the 6 probes, the Interviewer compiles and emits two complementary artifacts:

### Deliverable 1: `WORKFLOW.mk` (The Declarative Dependency DAG)
A clean, machine-readable Makefile establishing the topological dependency graph of the ticket lifecycle, using **Target Specialization** (the `build` vs `debugbuild` paradigm) to separate the **Essential Living Kernel** from **Modular Flanges**:

```makefile
# ==============================================================================
# 🛠️ WORKFLOW.mk: Multi-Target Ticket Lifecycle DAG
# (Stuart Feldman 1976 / Edsger Dijkstra 1975)
# ==============================================================================

.PHONY: all finish-fast finish-full \
        commit-fast commit-full \
        push-fast push-full \
        land-fast land-full \
        kernel-verified

# 🎯 Default Target: Bring active ticket to complete landed & consolidated state
all: finish-full

# ------------------------------------------------------------------------------
# 🧬 1. THE LIVING KERNEL (Non-Negotiable Prerequisite for ALL Targets)
# Neither fast nor full tracks can ever bypass this node.
# ------------------------------------------------------------------------------
kernel-verified: tdd-failing-repro apply-surgical-fix toolchain-clean approved-adversarial-report

# Toolchain proof-of-work oracle (mechanical exit code 0)
toolchain-clean:
	$(LINTER_CMD) --fatal-infos
	$(TEST_RUNNER_CMD)

# The Dijkstra Blocker Barrier (Discrete DAG Decomposition: 4a, 4b, 4c)
self_critical_review_round$(ROUND).md: $(IMPLEMENTATION_DIFF)
	invoke-subagent --role="Adversarial Code Reviewer" --rubric=$(CRITIC_RUBRIC) --out=$@

triaged-blockers-round$(ROUND): self_critical_review_round$(ROUND).md
	@if [ $(BLOCKER_COUNT) -gt 0 ]; then \
		echo "HALT: Active blockers require human triage sign-off."; \
		exit 1; \
	fi

approved-adversarial-report: self_critical_review_round$(ROUND).md triaged-blockers-round$(ROUND)
	@test $(shell grep -c "\[BLOCKER\]" $<) -eq 0

# ------------------------------------------------------------------------------
# 🎯 2. COMMIT TARGETS: "commit-fast" vs "commit-full"
# ------------------------------------------------------------------------------
# FAST: Kernel verified + human sign-off (Internal scripts, isolated bugfixes)
commit-fast: kernel-verified human-commit-approval
	git commit -F "$${SCRATCH_DIR:?}/commit_msg.txt"

# FULL: Kernel verified + concentric doc audits + API diamond review (Public APIs)
commit-full: kernel-verified concentric-doc-audit api-diamond-audit human-commit-approval
	git commit -F "$${SCRATCH_DIR:?}/commit_msg.txt"

# ------------------------------------------------------------------------------
# 🎯 3. PUSH TARGETS: "push-fast" vs "push-full"
# ------------------------------------------------------------------------------
# FAST: Pushes local verified branch for peer collaboration or early CI scratchpad
push-fast: commit-fast human-push-approval
	git push origin HEAD

# FULL: Demands SAT dependency solver lower-bound verification and blast-radius review
push-full: commit-full pub-downgrade-pass blast-radius-clean human-push-approval
	git push origin HEAD

# ------------------------------------------------------------------------------
# 🎯 4. LANDING TARGETS: "land-fast" vs "land-full"
# ------------------------------------------------------------------------------
# FAST: Remote CI green + human approval (Emergency hotfixes / repos without review bots)
land-fast: push-fast ci-remote-green human-landing-approval
	gh pr merge --squash

# FULL: Remote CI + multi-bot quiescence + changelog matrix sync (Enterprise monorepos)
land-full: push-full ci-remote-green all-bots-triaged changelog-matrix-synced human-landing-approval
	gh pr merge --squash

# ------------------------------------------------------------------------------
# 🧠 5. TERMINAL TARGETS: Loop Closure (Consolidation)
# Always runs to feed the sourdough starter, regardless of track!
# ------------------------------------------------------------------------------
finish-fast: land-fast sync-ticket-tracker clean-main-branch consolidate-scars
finish-full: land-full sync-ticket-tracker clean-main-branch consolidate-scars
```

### Deliverable 2: `SKILL.md` (The Operational Agent Skill)
A fully articulated Antigravity / Gemini CLI skill deployed to `~/.gemini/config/skills/<project>-ticket-workflow/SKILL.md` (or repo-local `.agents/skills/`), complete with:
- Frontmatter name, description, and shadowing precedence.
- Pinned Gatekeeper Rules (SDK pinning, commit barrier, push confirmation gate).
- Declarative target state machine mapping each target to verified physical invariants (eliminating numbered steps and imperative loops).
- The Six Pillars Self-Critical Review rubric and Discrete DAG Decomposition targets.
- The Visually Grounded UI Verification requirements (`SCAR-HCI-01`).
- The Post-Push Freeze and Multi-Bot Quiescence protocol.
- The Terminal Loop Closure & Scar Consolidation invariant.

---

## 📋 Interactive Interview Execution Template

When invoking this skill, proceed through the following phases:

1. **Phase 1: Environment & Stack Reconnaissance**:
   - Inspect active workspace root, `pubspec.yaml` / `package.json` / `Cargo.toml` / `pyproject.toml`.
   - Identify existing git status, branches, remote URLs, and CI workflows (`.github/workflows`).
2. **Phase 2: Conduct Socratic Probes 1 through 6**:
   - Present each probe cleanly to the human operator.
   - Summarize answers and highlight detected trade-offs.
3. **Phase 3: Synthesize `WORKFLOW.mk` & `SKILL.md` via `create-a-make-directed-skill`**:
   - Delegate the compilation to the `create-a-make-directed-skill` meta-skill, passing the domain telemetry, toolchain commands, scars, human gates, and API constraints extracted in Phases 1 & 2.
   - Apply the 5 Laws of Make-Directed Design to synthesize the pure `WORKFLOW.mk` DAG and companion `SKILL.md`.
   - Present drafts for human architectural review.
4. **Phase 4: Deploy & Verify**:
   - Write the compiled skill to `~/.gemini/config/skills/<name>/SKILL.md`.
   - Snapshot a copy to `workflows/<name>/SKILL.md`.
   - Verify toolchain accessibility and confirm the agent is ready for production tickets.

---

## 📦 Bundled Starter Templates & `skills.sh` Day-1 Bootstrap

This skill ships with starter templates under [`templates/`](./templates/):
- [`templates/WORKFLOW.mk`](./templates/WORKFLOW.mk) — Baseline Declarative Makefile DAG with bounded fan-in, hash-bound one-time approval tokens (`git rev-parse HEAD` for pre-edit and post-commit gates; `git write-tree` for pre-commit gates), automatic stale-token invalidation, and explicit cooperative-guardrail trust-boundary notes. (Token files are cooperative guardrails, not security boundaries against an adversarial agent with shell access; real enforcement requires protected branches, required human reviewers, separate credentials, or harness-level approval prompts.)
- [`templates/.scarignore`](./templates/.scarignore) — Default exclusion patterns for local and proprietary scars.
- [`templates/scar_packs/`](./templates/scar_packs/) — Seed scar packs (`core_systems_physics.md`, `git_workflow.md`, and `perl_polyglot.md`) ready to tailor during Probe 3.

**Note for `skills.sh` Users (Skills-Only Install)**:
If you installed these skills via `npx skills add RandalSchwartz/synthetic-scars-skills` (which installs skills without the Antigravity plugin's automatic `rules/AGENTS.md` global ruleset), ask `workflow-interviewer` on Day 1 to install the universal `AGENTS.md` Sourdough Starter bootloader into your repository root alongside `WORKFLOW.mk` and `.scarignore`.
