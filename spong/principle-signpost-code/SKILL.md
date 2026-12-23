---
name: principle-signpost-code
description: Mark sections, big steps, conventions, and non-obvious intent in flat code; delete narrating slop and workaround alibis.
---

# Signpost Code

Flat code needs signposts, not syntax narration.

Keep legal headers, issue/RFC links, branch "CR"/"XCR" (cr skill), and 4 comment shapes:
- File sections: "// === <group>" or "# === <group>" in multi-group files, with matching function prefixes (like "renderXXX", "apiXXX").
- Big steps: 1-line phase markers above multi-line blocks inside long or inlined functions ("// perform delete").
- Conventions and untyped shapes (once): top-of-file prefix rules, lock suffix rules ("xxxLocked expects s.Mu.Locked() to be called"), or map/unit shapes types cannot express ("// sessions[dirname][harness, sessid]"). Never repeat per function.
- Intent and constraints: negative choices ("ignore X because Y"), cross-thread coupling, external quirks, and public contracts.

Delete the rest: syntax narration ("// loop users"), empty banners, dead commented code, repeated conventions, workaround alibis ("IMPORTANT", "do not remove", "too risky", "fine for now"), and lint suppressions ("eslint-disable", "@ts-ignore", "@ts-expect-error", "# noqa"). On alibis or suppressions: trace callers and "git log -S" first, fix shape/symbol/check in code (principle-data-shape-first, principle-fix-root-cause, principle-enforce-in-code), then delete comment. Skip noisy section or phase markers on clear short code.
