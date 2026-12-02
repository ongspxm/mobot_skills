# devlog
entries cover:
- why the change
- current situation vs new change
- rough shape of change per component/area

split multiline, one point per line.
states: TODO new, DOING active, DONE done, PARK on hold, REJECT wontfix.
Set DOING on main when work starts; end as DONE, PARK, or REJECT.
DOING entries add worktree: branch -> path. Commit devlog.md on main before gwtadd (this makes sure devlog entry is on that branch); keep task steps in that worktree's todo.txt (with existing devlog: YYYY-MM-DD <short title>).
ORDER: older entries at bottom
entry heading: ## YYYY-MM-DD <STATE>. <short title>
Put one blank line before each entry heading.

migration: start clean devlog.md with header copied over,
save old file as YYYYMMDD-devlog.md (YYYYMMDD = most recent date in old file).
NOTE: when migrating, MOVE TODO, DOING, and PARK entries into new devlog.md (MOVE not COPY).

potential backlog:
- (... one-liner that i haven't expanded on ...)

todos:
- (... one-liner that i haven't expanded on ...)

## YYYY-MM-DD DONE. setup devlog
need one place for task context and decisions between dev and agent
currently task specs live in chat only; add docs/devlog.md as shared log
docs/devlog.md. seed header and entry format; AGENTS.md. add devlog read/edit rules
