# Review

Audit code, diffs, plans, or PRs before calling work done.

1. Reconstruct goal, constraints, and intended design before judging code.
2. Read full diff ("git diff" or tuicr) plus callers, types, tests, and boundaries.
3. Check deletion, reuse, native behavior, and simpler shape. Flag one-caller wrappers, speculative guards, and unverified failure patches.
4. Check correctness, edge validation, error paths, secrets, PII, dead code, debug residue, and comment slop/alibis/suppressions (principle-signpost-code skill). Check beyond symbol search: JSON/DB/wire/config formats, env/string keys, async/teardown/lock order, pinned deps, and shared state.
5. Run real checks + "pre-commit run --files <changed>" if ".pre-commit-config.yaml" exists; verify tests assert outputs, not internals. For contract, timing, or shared-state diffs: name 1-2 core safety facts and prove via principle-run-it-yourself skill (run real script/test with output, or mark UNPROVEN).
6. Check repo AGENTS.md rules + gate followed; branches keep "CR"/"XCR".
7. Number findings by severity (blocker, concern, nit) with file:line; drop unverified style/future-risk claims. Fix blockers only after OK; fix trivial nits directly; annotate real issues via cr skill ("CR" comments; never delete "CR"/"XCR" without explicit XCR verify).

Reply with: verdict, numbered findings by severity (file:line), checks + output (plus safety facts if applicable), remaining risk.
