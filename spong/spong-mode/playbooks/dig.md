# Dig

Read-only trace, ownership check, usage compare, and root-cause hunt. Edit nothing. Run when understanding code.

1. Name question, scope, and (for bugs/failures) expected vs observed behavior + repro.
2. Read matching AGENTS.md files and rawest primary sources (callers, types, tests, raw logs/dumps, config) over summaries; note any pro check the ask skipped.
3. Trace one real path from trigger to output or side effect (use read-only scout for big repo).
   For comparing symbols/usages: map what each represents, all populate/update (write) vs read sites (file:line), and when each runs.
4. For bugs or unclear behavior: repro on real surface first and narrow causes with specialist read-only probes (e.g., EXPLAIN ANALYZE on SQL, wire logs on races, DOM/screenshots on UI).
5. Check "git log" or "git blame" (or why skill) for hidden constraints, regressions, or safe-to-remove checks; run playbooks/research.md if local code not enough.
6. Stop once path, usage diff, or root cause (file:line) is clear. Do not catalog unrelated code.

Reply with: overview, usage table (meaning, populate/update, read sites), or root cause (file:line); step-by-step flow; repro/probe output; gotchas and assumptions; smallest next step (or "no change needed").
