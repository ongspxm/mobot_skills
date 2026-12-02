---
name: cr
description: Leave, address, and verify inline CR and XCR code review comments.
---

# CR

Inline review comments in code. Allowed on branches/worktrees; must clear before merge to main.

## Syntax

Comment prefix ("//", "#", "--", "/*", "(*", "<!--"):
- Open: "CR [<who>]: <caveman ask>" (or "CR <who> for <target>:")
- Done (inline): "XCR [<who>]: <ask or short summary> | <reply>"
- Done (convo): keep "XCR [<who>]: <ask>", add "XCR [<who>]: <reply>" below, then "CR [<who>]: <follow-up>" if needed

Examples:
- "// CR dev: inline one-caller helper"
- Good (inline): "// XCR dev: inline one-caller helper | done, inlined into parseCfg"
- Good (convo):
  "// XCR dev: inline one-caller helper with edge check"
  "// XCR agent: inlined into parseCfg; kept nil guard"
  "// CR dev: also handle empty string"
- Bad: "// XCR dev: done, inlined into parseCfg" (lost CR context)

## Lifecycle

1. Leave CR (review pass):
   - Trivial typo or style nit -> fix directly, no CR.
   - Real issue or question -> add "CR [<who>]: <ask>" above target line.
2. Address CR (implement pass):
   - Fix or reply -> flip "CR" -> "XCR", keep ask (or short summary), add "| <reply>" or next-line "XCR [<who>]: <reply>". Never drop ask.
   - Never delete others' "CR" (own CR may be deleted once fixed).
3. Verify XCR (review pass):
   - Good -> delete "XCR" thread.
   - Still broken -> keep "XCR" context and add "CR [<who>]: <follow-up>" (or flip single-line "XCR" -> "CR").
4. Merge gate:
   - Branch commits may keep "CR"/"XCR"; main merge and review-done require 0 in changed files (delete acked "XCR"; move deferred "CR" to issue/devlog and delete).

## Find open comments

```bash
rg -n '(^|\s)(//|#|--|/\*|\(\*|<!--)\s*\$?X?CR\b(\s+[A-Za-z0-9_.-]+(\s+for\s+[A-Za-z0-9_.-]+)?)?\s*:'
```

Reply with: counts (CR open, XCR pending, cleared), remaining file:line list.
