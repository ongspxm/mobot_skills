### Implement

Run for approved behavior changes, features, bug fixes, and focused edits.

1. Read target files + callers (run playbooks/dig.md or playbooks/design.md if path, shape, or root cause unclear); draft exact prose/diff + checks.
2. Pause at gate (spong-mode skill): show draft/diff (plus root cause file:line for bugs) + checks + "WT=<branch>" (unless docs/devlog.md only); wait for "ok to go?".
3. After OK, run gwtadd for target branch if not in it (unless docs/devlog.md only), then copy steps to todo.txt (todolist skill).
4. Delete dead code + unused paths first; reuse existing code + stdlib before new helpers or deps.
5. For bugs: read principle-fix-root-cause skill; write smallest failing regression test first when cheap local test exists, then make smallest root-cause fix (never swallow errors or add downstream guards for broken internal state).
   For features/edits: build one thin happy-path slice end to end first, then observed edge cases; keep core pure and validate at edges.
   Address target "CR" comments via cr skill ("CR" -> "XCR", keep ask context + inline or next-line reply; never delete others' "CR").
6. Read principle-test-outputs-not-guts skill -> add focused tests on observable outputs, not internals.
7. Fast check: run real checks (repro, command, UI, CLI, tests) + "pre-commit run --files <changed>" if ".pre-commit-config.yaml" exists. After 2+ failed tries on same assumption -> stop, test assumption via playbooks/dig.md, log "REVERT ..." in todo.txt, re-pause if root cause shifts.
8. Strip slop + unused comments (keep open "CR" and pending "XCR"); leave changes unstaged unless asked to commit.
9. Full review: run playbooks/review.md in fresh subsession ("SPONGPATH=...") before handoff (skip if user invoked "merge-worktree"; still pause before editing "docs/devlog.md").

Reply with: changes (plus root cause file:line if bug), checks + real output, remaining risk, branch/git status (plus commits if any).
