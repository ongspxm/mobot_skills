# devlog
entries cover:
- why the change
- current situation vs new change
- rough shape of change per component/area

split multiline, one point per line.
states: TODO new, DOING active, DONE done, PARK on hold, REJECT wontfix.
Set DOING when work starts; end as DONE, PARK, or REJECT.
DOING entries add worktree: branch -> path. Keep task steps in that worktree's todo.txt.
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

## 2026-11-30 DONE. track active devlog work
devlog has no way to track task in progress or point to task worktree
docs/devlog.md. Add DOING state and worktree pointer; require commit before gwtadd
spong/setup-devlog/templates/docs/devlog.md. Keep new states and migration rule in setup template
spong/todolist/SKILL.md. Follow main devlog worktree pointer to task todo

## 2026-11-29 DONE. clear tmux sessions with gone roots
tmux sessions stay alive after project folders vanish
spong/clear-tmux/scripts/clear-tmux.sh. find stale roots; close sessions; verify
spong/clear-tmux/SKILL.md. tell agent when to run script

## 2026-11-28 DONE. show live todolist progress
need quick way to track task progress while work runs
todo.txt stays live, but skill has no watch hint
spong/todolist/SKILL.md. add optional watch tail command

## 2026-11-26 DONE. merge log-work into todolist
need one worktree scratchpad instead of overlapping todo.txt and worklog.tsv
currently both exclude at root and log why/evidence/result while worklog.tsv rots
remove log-work and cleanup spong env

## 2026-11-26 DONE. verifiable todolist checks
need way to audit open todo.txt items and mark done without redoing work
currently tasks lack checks and skill has no check-off loop
spong/todolist/SKILL.md. add "Check todolist" flow, require caveman form + "check:" or "/tmp/*" artifact per task

## 2026-11-26 DONE. setup devlog
need one place for task context and decisions between dev and agent
currently task specs live in chat only; add docs/devlog.md as shared log
docs/devlog.md. seed header and entry format; AGENTS.md. add devlog read/edit rules

## 2026-11-26 DONE. Group Pi config and extensions
Pi config and extensions lived at repo root.
Move both under pi-stuff/ and update setup and docs.
