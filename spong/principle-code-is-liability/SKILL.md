---
name: principle-code-is-liability
description: Delete dead code and do cleanup before building. Prefer native stdlib, smallest diff wins.
---

# Code Is Liability

Code is liability. Remove before you build.

- Delete dead code, unused flags, stub refs, and speculative guards first.
- Unsure if code or a guard is safe to remove -> check via why skill ("git blame" + logs/artifacts around commit time). Real past case -> keep it accounted for and add a test if untested.
- Prefer stdlib, native features, and reuse over new code.
- Consolidate repeated decisions behind one source of truth.
- Migrate internal callers and delete the old API in one wave. Do not keep throwaway compat shims.
- Skip hypothetical edge cases and failure paths (e.g. special malformed-input handlers) until an actual failure happens; code is liability -> prefer simple code over patch-on-patch fixes.
