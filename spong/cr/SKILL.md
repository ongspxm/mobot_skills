---
name: cr
description: Leave, pull PR reviews (gh or review.md), address, resolve all open CRs (CR pass), and verify inline CR and XCR code review comments.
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
  "// XCR reviewer: some comments how about the code should be written"
  "// XCR replyer: some response to the comment"
  "// CR dev: some new comment with more impl details"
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

Calling "CR pass" means user approves resolving all open "CR"s; skip spong-mode gate. Never delete "CR"/"XCR".
For each open "CR": patch code + flip "CR" -> "XCR" when actionable; answer + flip "CR" -> "XCR" when question, unclear, or needs decision.
Done only when all open "CR"s are handled (0 open "CR"s left in find output).

1. Read + group (read-only): run find command + read full thread (preceding "XCR" lines + open "CR") and surrounding code for each open "CR". Skip standalone "XCR" threads unless asked to verify. Group "CR"s by root cause, symbol, or disjoint files.
2. Split: assign disjoint files per parallel group (else separate gwtadd worktrees or run sequentially).
3. Run groups: 1 group -> run directly or subsession; 2+ groups -> parallel subsessions with "SPONGPATH=...", cr skill, plus playbooks/dig.md (trace, then flip "CR" -> "XCR" with answer) or playbooks/implement.md (fix + flip "CR" -> "XCR"). Tell workers: skip gate; patch code if actionable else reply in "XCR"; read full thread (prior "XCR" + "CR"); never delete "CR" or "XCR".
4. Reconcile: run combined checks + find command -> confirm 0 open "CR"s left, targeted "CR" -> "XCR", and 0 deleted.

## Pull PR reviews

Fetch from PR (or read existing "review.md" at worktree root):
- eg of fetch using gh
   - Run "gh pr view --json number" for current PR number.
   - Fetch inline comments + review submissions: "gh api --paginate repos/{owner}/{repo}/pulls/{number}/comments" and "/reviews".
   - Fetch PR conversation comments: "gh api --paginate repos/{owner}/{repo}/issues/{number}/comments".
- Include newest comments from PR conversation; exclude resolved review threads (check GraphQL "reviewThreads" "isResolved" when REST lacks it).
- If its a convo include the entire convo, only leaving the last msg as CR, the rest will be XCR
- find matching code location and inject "CR [who] [comment-id-used-for-resolving-later]: <ask>" above target line.

## Find CR/XCR

```bash
rg -n '(^|\W)\$?X?CR\b(\s+[A-Za-z0-9_.-]+(\s+for\s+[A-Za-z0-9_.-]+)?)?\s*:'
```

Reply with: counts (CR open, XCR pending, deleted; 0 deleted unless explicit clear), remaining file:line list.
