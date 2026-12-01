# Git Command Cheat Sheet

Run commands from the intended working repository. Review status and staged changes before committing or pushing.

## Start and inspect

| Command | Use |
|---|---|
| `git init -b main` | Create a repository whose initial branch is `main` (Git 2.28+). |
| `git status --short --branch` | Show branch and concise working-tree/index state. |
| `git branch --show-current` | Print the current branch. |
| `git log --oneline --graph --decorate --all` | Inspect compact history and branch topology. |
| `git diff` | Inspect unstaged edits. |
| `git diff --cached` | Inspect staged edits before commit. |
| `git diff --name-only --diff-filter=U` | List unmerged paths during a conflict. |

## Stage and commit

| Command | Use |
|---|---|
| `git add file.c` | Stage a specific path. |
| `git add -p` | Interactively stage selected hunks. |
| `git restore --staged file.c` | Unstage a path without discarding its working-tree changes. |
| `git commit -m "Message"` | Create a commit with the staged snapshot. |
| `git commit --amend -m "Correct message"` | Replace the latest commit; avoid for published/shared commits. |
| `git show --stat --oneline HEAD` | Review latest commit and changed paths. |

## Identity

| Command | Use |
|---|---|
| `git config user.name "Name"` | Set identity for this repository. |
| `git config user.email "email@example.com"` | Set email for this repository. |
| `git config --global user.name "Name"` | Set identity for all of this account's repositories; use intentionally. |
| `git config --show-origin --get user.email` | Verify value and config source. |

## Remotes and collaboration

| Command | Use |
|---|---|
| `git clone URL folder` | Clone into a chosen local folder. |
| `git remote -v` | List remote fetch and push URLs. |
| `git remote add origin URL` | Add a named remote. |
| `git remote set-url origin URL` | Change a remote URL. |
| `git fetch origin` | Download remote refs without merging. |
| `git log --oneline main..origin/main` | Show commits on remote-tracking main not on local main. |
| `git pull --ff-only origin main` | Fetch and update current `main` only if a fast-forward is possible. |
| `git push -u origin main` | Push branch and set upstream tracking. |
| `git push origin feature/name` | Publish a branch without changing upstream config. |

## Ignore and untrack

| Command / pattern | Use |
|---|---|
| `.env` | Ignore a named environment file. |
| `build/` | Ignore a directory and its contents. |
| `*.log` then `!audit.log` | Ignore logs except a deliberately tracked exception. |
| `git check-ignore -v path` | Explain which ignore rule matches a path. |
| `git rm --cached config.env` | Stop tracking a file but retain its local copy. |

## Branching, merging, rebasing

| Command | Use |
|---|---|
| `git switch -c feature/search` | Create and switch to a branch. |
| `git switch main` | Switch to an existing branch. |
| `git branch -m old-name new-name` | Rename a local branch. |
| `git branch -d feature/name` | Safely delete a fully merged local branch. |
| `git push origin --delete feature/name` | Delete a remote branch. |
| `git merge --ff-only feature/name` | Fast-forward only; fail if histories diverged. |
| `git merge --no-ff -m "Merge feature into main" feature/name` | Create an explicit merge commit. |
| `git merge --abort` | Cancel an in-progress merge and return to its starting state. |
| `git rebase main` | Replay current unpublished commits on `main`. |
| `git rebase --continue` | Continue after resolving/staging a rebase conflict. |
| `git rebase --abort` | Cancel rebase and restore its starting state. |

## Conflict workflow

1. Run `git status` and `git diff --name-only --diff-filter=U`.
2. Edit each conflicted file; preserve the intended final content and remove `<<<<<<<`, `=======`, and `>>>>>>>` markers.
3. Run `git diff --check` and inspect the edited file.
4. Stage resolved paths with `git add path`.
5. Complete with `git commit` for a merge or `git rebase --continue` for a rebase.
6. Verify with `git status` and `git log --oneline --graph --decorate`.

## Safety reminders

- `.gitignore` does not untrack files already committed.
- Rotate a secret immediately if it was pushed; untracking it does not invalidate it or erase past history.
- Merge is the safe default for a branch actively shared by teammates; avoid rewriting shared history.
- Amend and rebase change commit IDs; use them on unpublished work or coordinate carefully.
- Never force-push to shared branches without explicit coordination and a protected workflow.
- Always verify remote URL, current branch, status, staged paths, and history before publishing.
