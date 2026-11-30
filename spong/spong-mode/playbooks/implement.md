### Implement

Run for approved behavior changes, features, bug fixes, and focused edits.

1. Read target files + callers (run playbooks/dig.md or playbooks/design.md if path, shape, or root cause unclear); draft exact prose/diff + checks.
2. Pause at gate (spong-mode skill): show draft/diff (plus root cause file:line for bugs) + checks; wait for "ok to go?".
3. After OK, copy steps to todo.txt via todolist skill; update as you work. Use gwtadd when isolation helps.
4. Delete dead code + unused paths first; reuse existing code + stdlib before new helpers or deps.
5. For bugs: read principle-fix-root-cause skill; write smallest failing regression test first when cheap local test exists, then make smallest root-cause fix (never swallow errors or add downstream guards for broken internal state).
   For features/edits: build one thin happy-path slice end to end first, then observed edge cases; keep core pure and validate at edges.
6. Read principle-test-outputs-not-guts skill -> add focused tests on observable outputs, not internals.
7. Run real checks on matching surface (original repro, command, UI, CLI, tests). If 2+ fixes fail same assumption -> stop, test shared assumption directly via playbooks/dig.md, record failed tries in todo.txt ("REVERT ..."), and re-pause if root-cause direction changes.
8. Strip slop + unused comments; keep "TODO:" and "HACKY:" intact; split commits by concern ("feat/fix/chore/docs: component. desc").
9. Run playbooks/review.md before handoff. If using worktree, leave open for review + fix comments there; run merge-worktree skill only after user OK.

Reply with: what changed (plus root cause file:line if bug), checks/repro run and real output, remaining risk, commits/branch/git status.
