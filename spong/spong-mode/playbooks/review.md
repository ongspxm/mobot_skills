### Review

Audit code, diffs, plans, or PRs before calling work done.

1. Reconstruct goal, constraints, and intended design before judging code.
2. Read full diff ("git diff" or tuicr) plus callers, types, tests, and boundaries.
3. Check deletion, reuse, native behavior, and simpler shape. Flag one-caller wrappers, speculative guards, and unverified failure patches.
4. Check correctness, edge validation, error paths, secrets, PII, dead code, and debug residue. Run blast-radius skill when diff touches external/wire/DB contracts or async/teardown timing.
5. Run real checks + "pre-commit run --files <changed>" if ".pre-commit-config.yaml" exists; verify tests assert outputs, not internals.
6. Check repo AGENTS.md rules + gate followed; branches keep "CR"/"XCR".
7. Number findings by severity (blocker, concern, nit) with file:line; drop unverified style/future-risk claims. Fix blockers only after OK; fix trivial nits directly; annotate real issues via cr skill ("CR" comments; never delete "CR"/"XCR" without explicit XCR verify).

Reply with: verdict, numbered findings by severity (file:line), checks + output, remaining risk.
