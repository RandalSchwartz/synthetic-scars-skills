# Synthetic Scars Sourdough Starter (`synthetic-scars-skills`)

Battle-tested declarative Makefile-DAG workflows, Socratic onboarding interview, architectural stress-testing, and Synthetic Scars invariants for autonomous AI coding agents.

Learn more about the research and public scar catalog at [syntheticscars.org](https://syntheticscars.org).

## Installation

### Antigravity Plugin (Full Bundle: Skills + Global `rules/AGENTS.md`)

Install directly in Antigravity from the Plugins Manager or CLI using this repository:

```bash
agy plugin install https://github.com/RandalSchwartz/synthetic-scars-skills
```

Installing as an Antigravity plugin automatically enables both the five skills below and the universal `rules/AGENTS.md` supervisory invariants.

### Cross-Agent Skills CLI (`skills.sh`)

For Claude Code, Codex, Cursor, Gemini CLI, and other compatible agents:

```bash
npx skills add RandalSchwartz/synthetic-scars-skills
```

Because `skills.sh` installs skills without Antigravity's automatic `rules/AGENTS.md` layer, run `workflow-interviewer` on Day 1 to generate a tailored `AGENTS.md`, `WORKFLOW.mk`, and `.scarignore` in your repository.

## Included Skills

- **`workflow-interviewer`**: Conducts a 6-probe Socratic interview to extract your repository's engineering physics and compile a bespoke `WORKFLOW.mk`, `.scarignore`, and starter scar packs (`core_systems_physics.md`, `git_workflow.md`, `perl_polyglot.md`).
- **`ticket-resolution-workflow`**: Baseline declarative Makefile-DAG workflow for disciplined ticket execution, TDD verification, adversarial code review, bot triage, and clean commit boundaries.
- **`senior-planner-mode`**: Pre-ticket architectural interrogation and backlog planning workflow that stress-tests proposals against invariants before writing code.
- **`create-a-make-directed-skill`**: Meta-skill for converting fragile imperative checklists into declarative dependency DAGs.
- **`field-scar-reporter`**: Distills a completed coding session into a scrubbed, self-contained Markdown field scar report (`field_scar_report.md`) ready to review and email to the Synthetic Scars project.

## License

MIT — see [LICENSE](./LICENSE).
