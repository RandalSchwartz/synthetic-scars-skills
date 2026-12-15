# Starter Scar Pack: Git Workflow & Repository Hygiene

Universal Git discipline invariants that prevent branch tracking accidents, dirty commits, unmergeable pushes, and worktree collisions.

---

## 1. Detached Tracking Discipline (`--no-track`) (`SCAR-GIT-01`)
* **The Wound**: Creating a feature branch from `origin/main` without `--no-track` binds the local branch's upstream to `origin/main`, causing a subsequent `git push` to push directly to the protected trunk or fail unexpectedly.
* **The Trap**: Running `git checkout -b feat/my-change origin/main` or `git worktree add -b feat/my-change <dir> origin/main` without `--no-track`.
* **The Circuit Breaker**: Before creating any branch from a remote-tracking ref, verify that upstream tracking is explicitly disabled until the first explicit push.
* **The Permanent Reflex**: Always pass `--no-track` when branching from a remote ref (`git checkout --no-track -b feat/<slug> origin/main` or `git worktree add --no-track -b feat/<slug> <dir> origin/main`), and bind upstream only on the approved push (`git push -u origin HEAD`).

## 2. Atomic Clean Commit Boundaries (`SCAR-GIT-02`)
* **The Wound**: Committing unrelated formatting churn, debug scratch files, or opportunistic refactors alongside a targeted fix obscures code review, breaks `git bisect`, and triggers reviewer cascades.
* **The Trap**: Running `git add -A` or `git commit -a` without inspecting `git status --short` and `git diff --cached`.
* **The Circuit Breaker**: Halt before staging or committing if `git status --short` shows untracked scratch artifacts or out-of-scope edits.
* **The Permanent Reflex**: Stage explicit paths only, inspect the exact staged diff, keep scratch files outside the repository tree, and require human approval before executing `git commit`.

## 3. Pre-Push Landability & Merge-Tree Verification (`SCAR-GIT-03`)
* **The Wound**: Pushing a branch whose base has diverged with conflicting edits on `origin/main` marks the pull request `CONFLICTING`, wasting CI cycles and forcing reviewers to re-audit after a rebase.
* **The Trap**: Assuming that a clean local working tree and passing local tests guarantee clean mergeability against `origin/main`.
* **The Circuit Breaker**: Before requesting push approval, verify mergeability against the live remote default branch.
* **The Permanent Reflex**: Run `git fetch origin main` and verify `git merge-tree $(git merge-base HEAD origin/main) HEAD origin/main` produces zero conflict markers (`<<<<`) before pushing.

## 4. Isolated Worktrees & Shared Branch Protection (`SCAR-GIT-04`)
* **The Wound**: Switching branches inside a shared primary checkout clobbers in-progress human edits, while force-pushing a shared or protected branch rewrites collaborator history.
* **The Trap**: Running `git checkout` or `git push --force` on a branch that another developer or agent is actively using.
* **The Circuit Breaker**: Never rewrite history on `main`, `master`, or any collaborator-owned branch, and never mutate an active dirty checkout.
* **The Permanent Reflex**: Isolate ticket work in dedicated worktrees, never force-push shared trunk branches, and when updating an approved feature branch after a rebase, use `--force-with-lease` only after explicit human confirmation.
