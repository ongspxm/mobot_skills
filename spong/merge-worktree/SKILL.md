---
name: merge-worktree
description: Merge a worktree branch into the repository root.
---

# Merge Worktree

Calling this skill means user approves worktree code. Skip review and extra merge approval. For "docs/devlog.md": "DOING -> DONE" flip dun need seek OK; new entry or prose edit needs OK.

1. Not in git worktree -> stop and exit.
2. Find target main branch (usually main or develop; check with "gwt list"). Ask if unclear.
3. Clear "CR"/"XCR" in changed files via cr skill -> 0 left (delete acked "XCR"; move deferred "CR" to issue/devlog and delete).
4. If ".pre-commit-config.yaml" exists: run "pre-commit run --files <branch + dirty files>". If fail -> fix, re-run until pass, then pause and ask if ok with changes.
5. Commit in current worktree; clean commits with short titles. Note "existing devlog: YYYY-MM-DD <short title>" or top "devlog:" draft in "todo.txt" before deleting worktree.
6. Cherry-pick commits onto target branch; resolve conflicts or ask if unclear.
7. Remove current worktree and cherry-picked branch with "gwtdel -D" ("gwtdel -k" to keep branch).
8. Update "docs/devlog.md" (devlog skill): if "existing devlog:" only flips "DOING -> DONE" (drop "worktree:"), edit directly; new entry (e.g. top "devlog:" draft) or prose edit -> draft and wait OK.
