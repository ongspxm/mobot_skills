---
name: merge-worktree
description: Merge a worktree branch into the repository root.
---

# Merge Worktree

Calling this skill means user approves code in current worktree. Skip code review and extra merge approval. If worktree "todo.txt" has "existing devlog:", draft the "DOING -> DONE" change and wait for explicit OK before editing "docs/devlog.md".

1. Not in git worktree -> stop and exit.
2. Find target main branch (usually main or develop; check with "gwt list"). Ask if unclear.
3. Clear "CR"/"XCR" in changed files via cr skill -> 0 left (delete acked "XCR"; move deferred "CR" to issue/devlog and delete).
4. Commit in current worktree; clean commits with concise descriptive titles. Note any "existing devlog: YYYY-MM-DD <short title>" in "todo.txt" before removing worktree.
5. Cherry-pick commits onto target branch; resolve conflicts or ask if unclear.
6. Remove current worktree and cherry-picked branch with "gwtdel -D" ("gwtdel -k" to keep branch).
7. If worktree "todo.txt" had "existing devlog:", draft updating that entry "DOING -> DONE" in "docs/devlog.md" (wait for gate OK before editing).
