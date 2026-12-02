### Custom Flow

Large, multi-phase, or cross-cutting work where no single playbook fits.

1. Read AGENTS.md, entry points, callers, constraints, external docs (playbooks/research.md if needed).
2. Split work into small ordered slices or PRs; list deps and keep files disjoint.
3. Draft slice plan + dep graph.
4. Pause at gate (spong-mode skill): show slices, deps, checks; wait for "ok to go?" before edits.
5. After OK, copy plan to todo.txt via todolist skill.
6. Run each slice with matching playbook; each slice keeps its playbook gate unless user approved all slices.
   Split shared state first: give parallel workers own files, keys, or gwtadd worktrees -> merge on read; use lock or single writer only when shared target is real invariant.
7. Verify unit and live behavior per slice before starting next.
8. Run playbooks/review.md per slice only when user requests review. If user invokes "merge-worktree", treat code as approved and skip review.
9. Merge slices with merge-worktree skill when user invokes it; that invocation approves code. If merge updates "docs/devlog.md", draft the change and wait for explicit OK before editing.

Reply with: slice graph, status per slice, check evidence, open items.
