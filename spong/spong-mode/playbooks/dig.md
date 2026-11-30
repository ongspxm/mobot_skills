### Dig

Read-only trace, ownership check, and root-cause hunt. Edit nothing.

1. Name question, scope, and (for bugs/failures) expected vs observed behavior + repro.
2. Read matching AGENTS.md files, callers, types, tests, logs, and config.
3. Trace one real path from trigger to output or side effect (use read-only scout for big repo).
4. For bugs or unclear behavior: repro on real surface first and narrow causes with read-only probes.
5. Check "git log" or "git blame" (or why skill) for hidden constraints, regressions, or safe-to-remove checks; run playbooks/research.md if local code not enough.
6. Stop once path or root cause (file:line) is clear. Do not catalog unrelated code.

Reply with: overview or root cause (file:line), step-by-step flow, repro/probe output, gotchas and assumptions, smallest next step (or "no change needed").
