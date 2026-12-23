# spong flows

inspired by pstack. pstack is improved by hill-climbing using the harness.
spong is heavily opionated. consistent caveman wording. tight and direct, helps keeps flow consistent

entry-point: spong-mode

## typical flows / use cases:

### adding a new feature
- PROMPT: curr: xxx feature is not implemented in yyy. spong dig to see how to impl it. gimme a plan and draft devlog entry
- (after checking and verifying plan)
- PROMPT: ok to go. add devlog entry and do the work in a gwtadd
- (... its doing stuff, writing code ...)
- PROMPT: spong review, suggest how to make the git diff more spong

### opening a new investigate of a bug
- PROMPT: obs: i was xxx happening when i was doing yyy. expect: zzz. spong dig and suggest a impl plan. draft a devlog entry.
- (after fighting with the model for a bit)
- PROMPT: okay add this devlog entry, and start impl work in a gwtadd

### using devlog as a task list and spinning up separate worktrees for each of them
- read devlog skill for more details
- PROMPT: devlog list todos, group by concerns. for each group of todos, open a gwtadd and impl it in that worktree. do it in parallel, in different subsession. DONE=verified that the api still works by spinning up on random port and testing the api req and check resp

### coming back to a worktree over in a fresh session
- PROMPT: spong status, give me next steps, no edits

### reviewing code and leaving comments for harness to resolve
- read cr skill for more details:
    - CR: spong dig how is xxx used? why do we need to define it here?
    - CR: this fn is rather light and can be inlined, do a spong review for this entire file and inline these
- PROMPT: do a cr pass, git diff for context

### resvoling pr comments
- PROMPT: inject gh comments as cr
- (... agent will go and pull down the comments and put them into the correct place)
- (then git diff to see if the comments are correctly imported)
- PROMPT: do a cr pass
