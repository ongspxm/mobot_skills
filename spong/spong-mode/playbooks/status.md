# Status

Repo status, clean pause, cold-start resume.

## Check

Read-only. Edit nothing. Run on "spong status" (full reply) or session start (quick check, flag drift).

1. Read todo.txt: get "existing devlog:" (or top "devlog:" draft), open "- [ ]", "next:", blockers.
2. Read docs/devlog.md (in worktree: also "git show main:docs/devlog.md"): get linked entry, "DOING", "PARK", top "TODO".
3. Check git + CRs: "git worktree list" (on main: read each worktree "todo.txt" if any), "git status -s", "git log -n 10 --oneline", "git diff <base>...HEAD", find CR/XCR via cr skill.
4. If used: "gh pr list", "gh issue list", "tmux list-sessions".
5. Spot drift (100%-done todo with unmerged commits, "DOING" entry missing worktree, dirty tree, open CR/XCR, stale links, gone worktrees) -> pick next step + playbook.

## Pause
1. Stop at atomic step; kill loose background work and make no irreversible writes.
2. Commit dirty edits as one "wip: <scope>" commit (note broken tree in body if red).
3. Update todo.txt via todolist skill.
4. If session hit repeated mistakes or non-obvious quirks, suggest 1-3 concrete fixes via reflect skill (proposals only; edit nothing without OK).
5. Report current step, file and branch pointers, and exact first resume action.

## Resume
1. Run Check above.
2. Missing or stale trail -> rebuild from chat history, "gh pr list", recent commits/issues, live repo.
3. Trust prior trail; diff done vs pending and do not redo finished steps.
4. Verify state once on real artifact -> run matching playbook.

Reply with: snapshot (devlog, todo, git, PRs/CRs), drift, stop/resume point (Pause/Resume), reflect ideas (if any), next step + playbook.
