---
name: devlog
description: Manage docs/devlog.md setup, entry drafting, claiming main TODOs, and log migration.
---

# Devlog

Shared task log at "docs/devlog.md". File holds schema + entries only; this skill owns workflow.

## Rules

- Read only entries relevant to task.
- Draft exact edit first -> pause at gate (spong-mode skill). NEVER edit "docs/devlog.md" without OK (except "DOING -> DONE" flip in merge-worktree).
- Clarify if devlog mismatches ask.
- Follow "docs/devlog.md" header format (1 blank line before "## YYYY-MM-DD ..."; older at bottom).

## Flow

- Claim main "TODO": draft "TODO -> DOING" + "worktree: <branch>" -> wait OK -> commit on "main" before "gwtadd" -> add "existing devlog: YYYY-MM-DD <short title>" in worktree "todo.txt" (todolist skill).
- Start in worktree: skip "DOING" on "main"; track in worktree "todo.txt" (optional top "devlog:" draft), then draft "docs/devlog.md" update on "main" at merge (merge-worktree skill) or park.
- Finish or pause: in merge-worktree, "DOING -> DONE" flip (drop "worktree:") on "existing devlog:" skips gate; new entry, "PARK", "REJECT", or prose edit -> draft on "main" and wait OK.

## Migration

When "docs/devlog.md" grows long (after OK):
1. Save old file as "docs/YYYYMMDD-devlog.md" ("YYYYMMDD" = newest entry date).
2. Start fresh "docs/devlog.md" with header.
3. MOVE (not COPY) all "TODO", "DOING", "PARK" entries to new file.

## Setup

Create "docs/devlog.md" from "templates/docs/devlog.md" and add "# devlog" block to "AGENTS.md".

1. Read "AGENTS.md" and "docs/devlog.md" if present. Draft changes -> pause at spong-mode gate.
2. Create "docs/devlog.md" only if missing:

```bash
top=$(git rev-parse --show-toplevel)
tpl="${SPONGPATH:-$HOME/.agents/skills/spong-mode}/../devlog/templates/docs/devlog.md"
[ -f "$tpl" ] || tpl="$top/spong/devlog/templates/docs/devlog.md"
mkdir -p "$top/docs"
if [ ! -e "$top/docs/devlog.md" ]; then
  sed "s/^## YYYY-MM-DD /## $(date +%F) /" "$tpl" > "$top/docs/devlog.md.tmp"
  mv "$top/docs/devlog.md.tmp" "$top/docs/devlog.md"
fi
```

3. Add "# devlog" block to "$top/AGENTS.md" if missing:

```bash
agents="$top/AGENTS.md"
if ! grep -q '^# devlog' "$agents" 2>/dev/null; then
  if [ -s "$agents" ]; then
    [ -z "$(tail -c 1 "$agents")" ] || printf '\n' >> "$agents"
    printf '\n' >> "$agents"
  fi
  cat <<'EOF' >> "$agents"
# devlog (your interface with dev)
- dev puts task details in "docs/devlog.md"; use devlog skill for read, update, migrate
- read only task-relevant entries; draft first, NEVER edit without OK (except "DOING -> DONE" flip in merge-worktree)
- clarify if devlog mismatches ask
EOF
fi
```

4. Verify with "git status" and "git diff". Commit only when asked.
