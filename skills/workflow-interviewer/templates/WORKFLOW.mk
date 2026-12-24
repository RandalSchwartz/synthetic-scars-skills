# WORKFLOW.mk: Declarative Agent Workflow DAG (Stuart Feldman 1976 / Edsger Dijkstra 1975)
# Invariants over sequential checklists. Topological sequence induced by target prerequisites.
# Bounded Fan-In Triad: 1 <= |Prerequisites| <= 3.
#
# Trust Boundary:
#   .state/*.token files are cooperative workflow guardrails designed to prevent
#   accidental skips or stale-diff reuse by a cooperative agent. They are NOT a
#   security boundary against an adversarial agent with shell access. Real
#   enforcement requires controls outside the agent's write boundary (protected
#   branches, required human PR reviewers, separate credentials, or harness-level
#   approval prompts).
#
# Hygiene & Consumption:
#   Add `.state/` to `.gitignore`.
#   Approval tokens bind to Git hashes (pre-edit / post-commit gates bind to
#   `git rev-parse HEAD`; pre-commit gates bind to `git write-tree`), invalidate
#   themselves (`rm -f`) on mismatch, and are consumed on use by their gated
#   `.PHONY` target. Re-running an upstream `.PHONY` target intentionally blocks
#   until fresh approval is granted.
#   Because all workflow targets are `.PHONY` with no separate phase-completion
#   stamp files (`.state/*.done`), invoking any downstream target (for example
#   `make approved-review`, `make commit`, `make push`, `make bot-quiescence`,
#   or `make land`) re-evaluates all upstream `.PHONY` gates and will block
#   unless all upstream tokens are re-supplied together (including post-commit
#   `make push` / `make land`, which re-traverse `commit`). Adopters who want
#   sequential gate-by-gate execution without re-minting upstream tokens should
#   replace the `.PHONY` phase gates with hash-bound `.state/*.done` stamp
#   targets.

.PHONY: all finish land ready-to-land bot-quiescence push commit approved-review approved-plan kernel-verified ci-clean test-clean static-analysis format-clean git-clean human-plan-approval human-review-approval human-commit-approval human-push-approval human-landing-approval clean

all: finish

finish: land
	@echo "Workflow complete. All gates verified and PR landed."

land: ready-to-land human-landing-approval
	@echo "Landing change..."
	@rm -f .state/land-approved.token

human-landing-approval:
	@test -f .state/land-approved.token || (echo "BLOCKED: Missing human landing approval token (.state/land-approved.token)" && exit 1)
	@expected=$$(git rev-parse HEAD) && \
	actual=$$(tr -d '[:space:]' < .state/land-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale human landing approval token (.state/land-approved.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/land-approved.token; \
		exit 1; \
	fi

ready-to-land: bot-quiescence
	@echo "Ready to land: Bot review threads quiescent."

bot-quiescence: push
	@echo "Checking review bot quiescence..."
	@test -f .state/bot-quiescent.token || (echo "BLOCKED: Review bot threads not quiescent (.state/bot-quiescent.token missing)" && exit 1)
	@expected=$$(git rev-parse HEAD) && \
	actual=$$(tr -d '[:space:]' < .state/bot-quiescent.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale review bot quiescence token (.state/bot-quiescent.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/bot-quiescent.token; \
		exit 1; \
	fi
	@rm -f .state/bot-quiescent.token

push: commit git-clean human-push-approval
	@echo "Pushing branch..."
	@rm -f .state/push-approved.token

human-push-approval:
	@test -f .state/push-approved.token || (echo "BLOCKED: Missing human push approval token (.state/push-approved.token)" && exit 1)
	@expected=$$(git rev-parse HEAD) && \
	actual=$$(tr -d '[:space:]' < .state/push-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale human push approval token (.state/push-approved.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/push-approved.token; \
		exit 1; \
	fi

commit: approved-review human-commit-approval
	@echo "Committing staged changes..."
	@rm -f .state/commit-approved.token

human-commit-approval:
	@test -f .state/commit-approved.token || (echo "BLOCKED: Missing human commit approval token (.state/commit-approved.token)" && exit 1)
	@expected=$$(git write-tree) && \
	actual=$$(tr -d '[:space:]' < .state/commit-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale human commit approval token (.state/commit-approved.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/commit-approved.token; \
		exit 1; \
	fi

approved-review: approved-plan kernel-verified human-review-approval
	@rm -f .state/review-approved.token

human-review-approval:
	@test -f .state/review-approved.token || (echo "BLOCKED: Missing human review approval token (.state/review-approved.token)" && exit 1)
	@expected=$$(git write-tree) && \
	actual=$$(tr -d '[:space:]' < .state/review-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale human review approval token (.state/review-approved.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/review-approved.token; \
		exit 1; \
	fi

approved-plan: human-plan-approval
	@rm -f .state/plan-approved.token

human-plan-approval:
	@test -f .state/plan-approved.token || (echo "BLOCKED: Missing human plan approval token (.state/plan-approved.token)" && exit 1)
	@expected=$$(git rev-parse HEAD) && \
	actual=$$(tr -d '[:space:]' < .state/plan-approved.token) && \
	if [ "$$actual" != "$$expected" ]; then \
		echo "BLOCKED: Stale human plan approval token (.state/plan-approved.token) -- expected $$expected, got $$actual. Invalidating token."; \
		rm -f .state/plan-approved.token; \
		exit 1; \
	fi

kernel-verified: ci-clean

ci-clean: test-clean static-analysis format-clean

test-clean:
	@echo "Running verification test suite..."
	@dart test

static-analysis:
	@echo "Enforcing zero compiler diagnostics..."
	@dart analyze --fatal-infos

format-clean:
	@echo "Enforcing code formatting..."
	@dart format --output=none --set-exit-if-changed .

git-clean:
	@git_status=$$(git status --porcelain --untracked-files=normal) || { echo "git status failed!"; exit 1; }; test -z "$$git_status" || { echo "Working tree is dirty!"; exit 1; }
