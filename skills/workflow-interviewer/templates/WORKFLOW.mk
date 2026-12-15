# WORKFLOW.mk: Declarative Agent Workflow DAG (Stuart Feldman 1976 / Edsger Dijkstra 1975)
# Invariants over sequential checklists. Topological sequence induced by target prerequisites.
# Bounded Fan-In Triad: 1 <= |Prerequisites| <= 3.

.PHONY: all finish land ready-to-land bot-quiescence push commit approved-review approved-plan kernel-verified ci-clean test-clean static-analysis format-clean git-clean human-plan-approval human-review-approval human-commit-approval human-push-approval human-landing-approval clean

all: finish

finish: land
	@echo "Workflow complete. All gates verified and PR landed."

land: ready-to-land human-landing-approval
	@echo "Landing change..."

human-landing-approval:
	@test -f .state/land-approved.token || (echo "BLOCKED: Missing human landing approval token (.state/land-approved.token)" && exit 1)

ready-to-land: bot-quiescence
	@echo "Ready to land: Bot review threads quiescent."

bot-quiescence: push
	@echo "Checking review bot quiescence..."
	@test -f .state/bot-quiescent.token || (echo "BLOCKED: Review bot threads not quiescent (.state/bot-quiescent.token missing)" && exit 1)

push: commit git-clean human-push-approval
	@echo "Pushing branch..."

human-push-approval:
	@test -f .state/push-approved.token || (echo "BLOCKED: Missing human push approval token (.state/push-approved.token)" && exit 1)

commit: approved-review human-commit-approval
	@echo "Committing staged changes..."

human-commit-approval:
	@test -f .state/commit-approved.token || (echo "BLOCKED: Missing human commit approval token (.state/commit-approved.token)" && exit 1)

approved-review: approved-plan kernel-verified human-review-approval

human-review-approval:
	@test -f .state/review-approved.token || (echo "BLOCKED: Missing human review approval token (.state/review-approved.token)" && exit 1)

approved-plan: human-plan-approval

human-plan-approval:
	@test -f .state/plan-approved.token || (echo "BLOCKED: Missing human plan approval token (.state/plan-approved.token)" && exit 1)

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
	@git diff --exit-code || (echo "Working tree is dirty!" && exit 1)
