# Implement

Run for approved behavior changes, features, bug fixes, and focused edits.

1. Read target files + callers (run playbooks/dig.md or playbooks/design.md if path, shape, or root cause unclear); draft exact prose/diff + checks.
2. Pause at gate (spong-mode skill): show draft/diff (plus root cause file:line for bugs) + checks + "WT=<branch>" (unless docs/devlog.md only); wait for "ok to go?".
3. After OK: if claiming "docs/devlog.md" "TODO", claim on "main" first (devlog skill). Run gwtadd if not in target branch (unless docs/devlog.md only) and copy steps to todo.txt (todolist skill).
4. Delete dead code + unused paths first; reuse existing code + stdlib before new helpers or deps.
5. For bugs: read principle-fix-root-cause skill; write smallest failing regression test first when cheap local test exists, then make smallest root-cause fix (never swallow errors or add downstream guards for broken internal state).
   For features/edits: build one thin happy-path slice end to end first, then observed edge cases; keep core pure and validate at edges.
   Address "CR"s via cr skill (batch -> "CR pass"; flip "CR" -> "XCR" keeping ask + reply; never delete "CR"/"XCR").
6. Read principle-test-outputs-not-guts skill -> add focused tests on observable outputs, not internals.
7. Fast check: run real checks (repro, command, UI, CLI, tests) + "pre-commit run --files <changed>" if ".pre-commit-config.yaml" exists. After 2+ failed tries on same assumption -> stop, test assumption via playbooks/dig.md, log "REVERT ..." in todo.txt, re-pause if root cause shifts.
8. Strip slop, alibis, and unused comments via principle-signpost-code skill (keep open "CR" and pending "XCR"); leave changes uncommitted unless asked to commit.
9. Full review: run playbooks/review.md in fresh subsession ("SPONGPATH=...") before handoff (skip in "merge-worktree"; still gate new/prose "docs/devlog.md" edits).

Reply with: changes (plus root cause file:line if bug), checks + real output, remaining risk, branch/git status (plus commits if any).
