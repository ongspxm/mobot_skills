---
name: merge-worktree
description: Merge a worktree branch into the repository root.
---

# Merge Worktree

1. Not in git worktree -> stop and exit.
2. Find target main branch (usually main or develop; check with "gwt list"). Ask if unclear.
3. Commit in current worktree; clean commits with concise descriptive titles. Note any "devlog: YYYY-MM-DD <short title>" in "todo.txt" before removing worktree.
4. Cherry-pick commits onto target branch; resolve conflicts or ask if unclear.
5. Remove current worktree and cherry-picked branch with "gwtdel -D" ("gwtdel -k" to keep branch).
6. If worktree "todo.txt" had "devlog:", draft updating that entry "DOING -> DONE" in "docs/devlog.md" (wait for gate OK before editing).
