# Assignment 2 — Git Scenario-Based Assessment

## Assignment overview

This folder contains Bash-style answers for all 20 Git scenarios in the HCL assessment, a concise command cheat sheet, and a PowerShell verification demonstration. Scenario commands are written for a Bash-style terminal and Git 2.28 or newer. The demonstration uses PowerShell 5.1 and isolated local repositories in a unique scratch folder under `demonstrations`; it removes that folder when the run finishes.

## Solutions

- [Part 1 — Git Fundamentals (Q01–Q10)](Part-1-Git-Fundamentals.md)
- [Part 2 — Branching and Merging (Q11–Q20)](Part-2-Branching-and-Merging.md)
- [Git Command Cheat Sheet](Git-Command-Cheat-Sheet.md)
- [Test Report](TEST-REPORT.md)

## All question titles

### Part 1 — Git Fundamentals

1. Starting Version Control for a Billing Project
2. Configuring Identity and Making the First Commit
3. Committing Only the Finished Work
4. Joining a Team by Cloning the Repository
5. Publishing a Local Project to GitHub
6. Push Rejected: Syncing with Teammates
7. Keeping Passwords and Build Files Out of Git
8. A Password Was Already Committed
9. Moving from HTTPS to SSH
10. Fixing the Last Commit Before Pushing

### Part 2 — Branching and Merging

11. Building a Feature Without Touching main
12. Renaming and Cleaning Up Branches
13. Merging a Finished Feature in a Straight Line
14. Merging Parallel Work with a Merge Commit
15. Resolving a Merge Conflict in the Website Title
16. Cancelling a Risky Merge
17. Rebasing a Feature onto the Latest main
18. Conflict in the Middle of a Rebase
19. Merge or Rebase on a Shared Branch?
20. Release Week: Feature Branch to Production

## Important Git concepts

- The working tree contains edits; the index (staging area) selects what enters the next commit.
- Commits are immutable snapshots. A commit records its parent(s), tree and message.
- A remote such as `origin` is a named connection; tracking branches make routine push/pull commands shorter.
- A fast-forward moves a branch pointer without creating a merge commit; `--no-ff` preserves a visible merge point.
- Merge incorporates histories without rewriting existing commits. Rebase recreates unpublished commits on a new base.
- `.gitignore` prevents untracked files from being added by default; it does not untrack files already committed.
- SSH authentication is separate from changing a remote URL; the key must be securely created, loaded, and registered with the hosting account.

## Run the verification demonstrations

From this directory in Windows PowerShell:

```powershell
.\demonstrations\Verify-GitScenarios.ps1
```

If the current PowerShell execution policy blocks local scripts, run it with a process-scoped bypass instead of changing persistent policy:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\demonstrations\Verify-GitScenarios.ps1"
```

The script creates disposable local repositories and local bare remotes, assigns identity only within those temporary repositories, prints a pass/fail result for each scenario, and removes its temporary directory on exit. It makes no GitHub connections, does not create SSH keys, and does not operate on the assignment folders or root workspace repository. See [TEST-REPORT.md](TEST-REPORT.md) for what the local simulation does and does not establish.
