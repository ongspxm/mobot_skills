---
name: push-public
description: Publish main's tree on public as clean commits, without main history.
---

# Push Public

Publish "main" -> "public/main" as clean concern-split commits. Public keeps own history.

## 1. Prep worktree and diff (no pause)

1. Run "git fetch public main". Reuse "public" worktree from "git worktree list --porcelain", or add "$root/.wt-public" on "public" ("-b public public/main" if new; "root" = main worktree).
2. Switch to the public worktree, then clean and rebase onto "public/main":

```bash
git reset --hard HEAD &&
git clean -fd &&
git rebase public/main
```

3. Load "main" files (HEAD stays "public"), run pushpublic.sh, save target tree, unstage:

```bash
git read-tree --reset -u main &&
{ [[ ! -e pushpublic.sh ]] || bash pushpublic.sh; } &&
git add -u &&
git update-ref refs/worktree/public-target "$(git write-tree)" &&
git reset
```

4. Run "git diff --quiet HEAD refs/worktree/public-target" -> exit 0 means "git update-ref -d refs/worktree/public-target" and stop. Else read "git diff --stat HEAD refs/worktree/public-target" and "git diff HEAD refs/worktree/public-target" ("git log -n 20 --oneline main" for intent only), then split files/hunks by concern (spong-mode skill git rules; never generic sync).

## 2. Gate

Pause at spong-mode gate: show planned commits (message + files/hunks).
Unless i say to just go, in that case, just go ahead.

## 3. Commit and push

1. Save "before=$(git rev-parse HEAD)".
2. Each planned commit: stage files/hunks ("git add -f -- <paths>" or "git add -p"), read "git diff --cached", commit.
3. Verify parity: "git diff --exit-code HEAD refs/worktree/public-target && test -z "$(git status --short -uall)" && git update-ref -d refs/worktree/public-target".
4. Run "git push public public:main && git log --oneline $before..HEAD".

Reply with: new commits on public.
