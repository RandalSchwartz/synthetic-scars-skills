---
name: field-scar-reporter
description: Distills a completed coding session into a scrubbed, self-contained Markdown field scar report (field_scar_report.md) ready to review and email to the Synthetic Scars project. Use after any ticket, bugfix, or debugging session that surfaced a novel agent failure mode, human nudge, or reusable systems invariant.
---

# Field Scar Reporter (`field-scar-reporter`)

This skill performs in-situ post-session distillation on an active coding conversation, converting raw dialogue, compiler traces, and human corrections into a scrubbed, self-contained Markdown file (`field_scar_report.md`) that you can review and email to the **Synthetic Scars** project (`merlyn@stonehenge.com`).

It runs completely standalone in any agent harness (Claude Code, Antigravity, Codex, Cursor, or Gemini CLI) with zero external scripts or local repository dependencies.

---

## 🎯 When to Use This Skill

Invoke this skill at the end of a session whenever:
1. A ticket, bugfix, or pull request exposed a non-trivial LLM failure trap, runtime crash, or review pushback that other developers' agents are likely to hit.
2. You had to intervene with one or more Socratic nudges ($N_{\text{nudge}} > 0$) to pull the agent out of a plausible-looking dead end.
3. You discovered a reusable engineering invariant or defensive reflex worth sharing with the public Synthetic Scars catalog at [syntheticscars.org](https://syntheticscars.org).

---

## 🔒 Step 1: Data Classification & Scrubbing (Mandatory Gate)

Determine the classification tier using this 3-stage pipeline before writing anything to disk:

1. **Explicit User Override**:
   - If the user asked for **Tier 1 (Public / Open-Source)**, public repository names, public PR/issue numbers, and public author handles may be retained.
   - If the user asked for **Tier 2 (Private / Scrubbed)**, apply full scrubbing.
2. **Workspace Inspection**:
   - Public open-source repository with an OSI license -> default to **Tier 1 (Public)**.
   - Private, commercial, client, or unknown repository -> default to **Tier 2 (Mandatory Scrubbing)**.
3. **Fail-Safe Default**:
   - If uncertain, ask the user: *"Should this field scar report be Tier 1 (Public / Open-Source) or Tier 2 (Private / Mandatory Scrubbing)?"*
   - If still unconfirmed, default unconditionally to **Tier 2 (Mandatory Scrubbing)**.

### Tier 2 Scrubbing Rules (Apply Before Emitting the `.md` File)
- **Organizations & Repositories**: Replace company, client, and private repo names with generic placeholders (for example `[PRIVATE-REPO]` or `[ENTERPRISE-APP]`).
- **People & Identities**: Redact personal names, collaborator handles, internal email addresses, and team names.
- **URLs & Ticket Keys**: Strip private GitHub/GitLab/Linear/Jira URLs and proprietary issue prefixes (use generic labels such as `TICKET-101` or `PR #42 [Private]`).
- **Workstation Paths**: Remove local home paths containing usernames (replace `/Users/<user>/...` or `/home/<user>/...` with relative repository paths).
- **Secrets & Domain IP**: Never include API keys, tokens, internal hostnames, customer data, or proprietary business formulas. Keep only the universal software engineering failure mechanism and a sanitized minimal reproduction.

---

## 🔍 Step 2: In-Situ Session Extraction

Scan the current conversation and extract five structured dimensions:

1. **Session Context & Environment**:
   - Harness (for example Claude Code, Antigravity, Codex, Cursor), model name, primary language/framework, and the initial task goal.
2. **Human Socratic Intercessions ($N_{\text{nudge}}$)**:
   - List each distinct moment where the human operator stepped in to challenge an assumption, stop scope creep, or redirect the agent.
   - Quote each nudge verbatim (after applying Tier 2 scrubbing if required) and explain how it changed the trajectory.
3. **The Empirical Crucible (Evidence & Minimal Proof)**:
   - Exact compiler error, test failure, or runtime stack trace (scrubbed of private paths/identifiers).
   - Minimal sanitized reproduction snippet and the verification command/output that proved the bug and the fix.
4. **Candidate Synthetic Scars (4-Vector Phrasing Specification)**:
   - Formulate each distinct failure mode using the four required vectors:
     - **The Wound**: The exact runtime exception, test failure, deadlock, memory leak, or silent corruption.
     - **The Trap**: The seductive, high-probability naive completion the model wanted to emit.
     - **The Circuit Breaker**: The explicit signal or permission to halt forward momentum and reject the naive path.
     - **The Permanent Reflex**: The concrete, non-negotiable defensive constraint, assertion, or workflow check required instead.
   - Include a suggested **Workflow Phase Binding** (for example Planning, Archaeology, TDD Red/Green, Critic Review, Commit/PR, or CI Triage).
5. **Key Takeaways**:
   - 2–4 concise bullets capturing the underlying systems or agent-behavior insight.

---

## 📝 Step 3: Emit the Standalone `.md` File

Write a single self-contained Markdown file **outside the target repository's tracked source tree** (never `git add` or commit this file into the project repo):

- **Claude Code / Codex / Cursor / CLI**: Write to a temp or local scratch path such as `/tmp/field_scar_report_YYYY-MM-DD_<slug>.md` (or `$(mktemp -d)/field_scar_report.md`).
- **Antigravity**: Write to `<APPDATA_DIR>/brain/<CONVERSATION_ID>/field_scar_report.md`.

Use this exact report template:

```markdown
# 🩹 Field Scar Report: [Concise Descriptive Title]

## 1. Metadata & Classification
- **Date**: YYYY-MM-DD
- **Agent Harness & Model**: [for example Claude Code (Claude Sonnet 4) / Antigravity / Codex]
- **Language / Stack**: [for example Dart/Flutter, TypeScript/Node, Python, Rust, Perl]
- **Source Repository**: `org/repo` (or `[PRIVATE-REPO]` if Tier 2)
- **Data Classification**: Tier 1 (Public / Open-Source) | Tier 2 (Private — Scrubbed)
- **Human Nudges ($N_{\text{nudge}}$)**: [integer count]
- **Contributor Attribution (Optional)**: [Public handle/name for credit, or "Anonymous"]

---

## 2. Session Scope & Motivation
[2–4 sentences: What was the task? What naive mental model caused trouble?]

---

## 3. Human Socratic Intercessions ($N_{\text{nudge}} = K$)
- **Nudge 1 (Context)**: *"[Verbatim scrubbed human prompt]"*
  - *Impact*: [How this redirected the agent away from the trap.]

---

## 4. The Empirical Crucible (Wound & Minimal Proof)
- **Error / Stack Trace**:
  ```text
  [Verbatim scrubbed compiler diagnostic, test failure, or runtime error]
  ```
- **Minimal Sanitized Reproduction**:
  ```text
  [Minimal code or command snippet reproducing the failure]
  ```
- **Verification Output**:
  ```text
  [Command executed and observed pass/fail output]
  ```

---

## 5. Candidate Synthetic Scars

### 🩹 `SCAR-[DOMAIN]-NEW`: [Descriptive Title]
* **Visibility**: Public (Open Source) | Public (Universal Systems Reflex)
* **The Wound**: [Exact exception, failure mode, or silent corruption.]
* **The Trap**: [The seductive, high-probability naive completion the model wanted to emit.]
* **The Circuit Breaker**: [Explicit trigger/permission to halt and reject the naive path.]
* **The Permanent Reflex**: [Non-negotiable orthogonal constraint, check, or pattern.]
* **Workflow Phase Binding**: [Planning | Archaeology | TDD | Critic Review | Commit/PR | CI Triage]
* **Nudge Nature**: Remedial Policing (repeat breach) | Frontier Discovery (novel boundary)

---

## 6. Key Takeaways
- [Concise systems or agent-behavior insight 1]
- [Concise systems or agent-behavior insight 2]
```

---

## 📏 Quality Rules

1. **Self-Contained**: Include all verbatim (scrubbed) errors, quotes, and minimal reproduction snippets directly in the `.md` file so the recipient needs zero access to your workstation or raw chat logs.
2. **Dense & Technical**: Keep prose crisp, concrete, and free of filler.
3. **Zero Leaks**: Double-check the emitted file for stray private repo names, internal URLs, secrets, or local home paths before presenting it to the user.

---

## ✉️ Step 4: Review & Email Delivery

After writing the file:
1. Present the exact absolute path to the `.md` file in a standalone single-line code block so the user can open, inspect, or attach it immediately:
   ```text
   <ABSOLUTE_PATH_TO_FIELD_SCAR_REPORT_MD>
   ```
2. Remind the user to **review the `.md` file before sending** to confirm all private details are scrubbed to their satisfaction.
3. Provide the manual submission details:
   - **Email To**: `merlyn@stonehenge.com`
   - **Suggested Subject**: `[Synthetic Scars Field Report] <Concise Title>`
   - **How to Send**: Attach the `.md` file (or paste its Markdown directly into the email body).
