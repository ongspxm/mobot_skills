---
name: cr
description: Leave, address, batch-triage (CR pass), and verify inline CR and XCR code review comments.
---

# CR

Inline review comments in code. Branches/worktrees keep "CR"/"XCR"; clear only via merge-worktree skill or explicit user request.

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
2. Address CR (implement or CR pass):
   - Read prior "XCR" lines in same thread + surrounding code first so fix/reply honors earlier decisions.
   - Fix or reply -> flip "CR" -> "XCR", keep ask (or short summary), add "| <reply>" or next-line "XCR [<who>]: <reply>".
   - Never drop ask. Never delete "CR" or "XCR" here (even if fixed or owner unclear) -> leave for reviewer verify.
3. Verify XCR (reviewer or explicit clear only):
   - Run only on explicit user clear or merge-worktree skill; never self-verify own fix.
   - Good -> delete "XCR" thread.
   - Still broken -> keep "XCR" context, add "CR [<who>]: <follow-up>" (or flip single-line "XCR" -> "CR").
4. Merge gate:
   - Branches keep "CR"/"XCR". Need 0 in changed files only at merge-worktree skill or explicit clear: delete acked "XCR"; move deferred "CR" to issue/devlog, then delete.

## CR pass

Batch-handle open "CR"s. Never delete "CR"/"XCR".

1. Read + group (read-only): run find command + read full thread (preceding "XCR" lines + open "CR") and surrounding code for each open "CR". Skip standalone "XCR" threads unless asked to verify. Group "CR"s by root cause, symbol, or disjoint files.
2. Split: assign disjoint files per parallel group (else separate gwtadd worktrees or run sequentially); let spong-mode skill gate handle unclear or big changes.
3. Run groups: 1 group -> run directly or subsession; 2+ groups -> parallel subsessions with "SPONGPATH=...", cr skill, plus playbooks/dig.md (trace, then flip "CR" -> "XCR" with answer) or playbooks/implement.md (fix + flip "CR" -> "XCR"). Tell workers: read full thread (prior "XCR" + "CR"); never delete "CR" or "XCR".
4. Reconcile: run combined checks + find command -> confirm targeted "CR" -> "XCR" and 0 deleted.

## Find CR/XCR

```bash
rg -n '(^|\s)(//|#|--|/\*|\(\*|<!--)\s*\$?X?CR\b(\s+[A-Za-z0-9_.-]+(\s+for\s+[A-Za-z0-9_.-]+)?)?\s*:'
```

Reply with: counts (CR open, XCR pending, deleted; 0 deleted unless explicit clear), remaining file:line list.
