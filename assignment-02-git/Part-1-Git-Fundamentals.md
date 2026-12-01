# Part 1 — Git Fundamentals

Commands are written in Bash syntax, to be run from the stated repository/folder. Replace only values the scenario leaves unspecified. The scenario values, filenames, URLs and commit messages below are preserved from the assessment.

## Q01 — Starting Version Control for a Billing Project

**Scenario.** Meera's `billing-app` has `billing.c`, `utils.c` and `README.md`, but no repository. The shell is already inside `billing-app`.

**Commands**

```bash
git init -b main
git status --short
```

`git init -b main` creates the repository with `main` as its initial branch. `git status --short` shows the three project files as untracked (`??`).

**Expected final state.** The current branch is `main`; the three files remain untracked and no commit exists yet. Do not stage or commit because the task only asks to initialize and inspect.

## Q02 — Configuring Identity and Making the First Commit

**Scenario.** Arjun's initialized college website repository contains untracked `index.html` and `style.css`.

**Commands**

```bash
git config --global user.name "Arjun Kumar"
git config --global user.email "arjun@example.com"
git add index.html style.css
git commit -m "Add initial landing page"
git log -1 --format='%h %an <%ae> %s'
```

The two `--global` settings apply to every repository for this computer account. `git add` stages exactly the requested files, and `git commit` records them with the required message and author. Verify the commit metadata with `git log`.

**Expected final state.** One commit contains both files, authored by Arjun Kumar (`arjun@example.com`). **Precaution:** Global identity affects future commits in every repository; confirm these are the user's intended global details before using these commands. In a shared or managed computer, prefer repository-local configuration instead.

## Q03 — Committing Only the Finished Work

**Scenario.** `attendance.py` is modified, `report.py` is new, and tracked `notes.txt` has unrelated edits that must remain uncommitted.

**Commands**

```bash
git add attendance.py report.py
git diff --cached --name-only
git commit -m "Add attendance report"
git status --short
```

Path-specific `git add` leaves `notes.txt` out of the index. Inspect the staged names before committing. The final status should show only ` M notes.txt` (format may vary with status configuration).

**Expected final state.** The new commit contains `attendance.py` and `report.py`; the edit to `notes.txt` remains modified and unstaged.

## Q04 — Joining a Team by Cloning the Repository

**Scenario.** Priya needs a local folder named `inventory` for TechSoft's repository.

**Commands**

```bash
git clone https://github.com/techsoft/inventory-system.git inventory
cd inventory
git log --oneline
```

The second `clone` argument selects the destination directory name. `git log --oneline` shows one concise line per commit.

**Expected final state.** `inventory` is a clone with its remote configured as `origin`, and its short history is displayed. The URL is the assessment's example; do not connect to it for the local demonstration.

## Q05 — Publishing a Local Project to GitHub

**Scenario.** `library-app` already has three commits on `main`; Karthik's empty GitHub repository is `git@github.com:karthik/library-app.git`.

**Commands**

```bash
git remote add origin git@github.com:karthik/library-app.git
git push -u origin main
git remote -v
```

`remote add` names the destination `origin`. `push -u` publishes `main` and records `origin/main` as its upstream; `remote -v` verifies fetch and push URLs.

**Expected final state.** All three commits are present remotely and local `main` tracks `origin/main`. **Precaution:** Confirm the remote URL and repository before pushing; the example URL is documentation, not permission to publish.

## Q06 — Push Rejected: Syncing with Teammates

**Scenario.** Sneha's `main` push is rejected because a teammate has already pushed commits. She must inspect before merging.

**Commands**

```bash
git fetch origin
git log --oneline main..origin/main
git merge origin/main
git push origin main
```

`fetch` downloads remote objects and updates remote-tracking refs without merging. The two-dot range lists commits reachable from `origin/main` but not local `main`. Merge after review, resolve any conflicts if necessary, then push the combined history.

**Expected final state.** Local and remote `main` contain Sneha's commit and the teammate's commits. The scenario states that the merge completes without conflicts.

## Q07 — Keeping Passwords and Build Files Out of Git

**Scenario.** Track `main.c`, `utils.c`, `.gitignore`, and audit log `audit.log`; ignore the password file, build output, and other logs.

**Required `.gitignore` contents**

```gitignore
config.env
build/
*.log
!audit.log
```

The exception rule follows `*.log` so `audit.log` is visible to Git. `build/` ignores the compiler output directory.

**Commands**

```bash
git status --short
git add .gitignore main.c utils.c audit.log
git diff --cached --name-only
git commit -m "Add source files and gitignore"
```

Check that status lists only the four intended untracked paths, and inspect the staged names before committing.

**Expected final state.** The required four files are committed. `config.env`, `build/`, `debug.log`, and `error.log` remain untracked and absent from status.

## Q08 — A Password Was Already Committed

**Scenario.** Rahul's already-pushed `config.env` is now listed in `.gitignore`; he must keep the local copy, remove it from tracking, commit, and push.

**Commands**

```bash
git rm --cached config.env
git status --short
test -f config.env && echo "Local config.env is still present"
git commit -m "Stop tracking config.env"
git push origin main
```

`--cached` removes the path from the index but leaves the working-tree file. The `.gitignore` rule then keeps the local file from being re-added by ordinary `git add .`.

**Why `.gitignore` alone did not work (2 sentences):** `.gitignore` affects untracked files; `config.env` was already tracked in the index. Remove it from the index with `git rm --cached` while retaining the working copy.

**Password action (1 sentence):** Rahul should immediately rotate/revoke the exposed password and update any dependent services, because removing the file from the latest commit does not erase it from prior remote history.

**Expected final state.** `config.env` is absent from the current commit's tracked paths but still exists locally; the commit is pushed to `origin/main`. **Precaution:** A leaked secret is compromised even after untracking; rotation is essential, and history rewriting alone cannot revoke it.

## Q09 — Moving from HTTPS to SSH

**Scenario.** Rahul's payroll repository currently uses `https://github.com/rahul/payroll.git`; the assessment assumes Linux or macOS and Rahul will add the public key to GitHub himself.

**Commands — Linux/macOS Bash**

```bash
ssh-keygen -t ed25519 -C "rahul@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
git remote set-url origin git@github.com:rahul/payroll.git
git remote -v
```

`ssh-keygen` creates the key pair at the default path; protect the private key and use a passphrase when appropriate. The `ssh-agent` holds the private key for authentication. Copy only the `.pub` output into GitHub account settings. Test the account's SSH access before changing and verifying the `origin` URL.

**Expected final state.** SSH authentication succeeds after the public key is registered, and `origin` uses `git@github.com:rahul/payroll.git`. **Precaution:** Never share or print the private key. The demonstration does not run these commands or make a real GitHub connection.

## Q10 — Fixing the Last Commit Before Pushing

**Scenario.** Sneha's unpublished latest commit is `Add loginn page`; `login.css` is untracked. The preceding published commit is `9f8e7d6 Add database connection`.

**Commands**

```bash
git add login.css
git commit --amend -m "Add login page"
git log --oneline -2
git show --stat --oneline HEAD
```

`git add` stages the omitted file. `commit --amend` replaces the latest local commit with a corrected message and the staged file; it does not add a separate commit. Verify that the new `HEAD` includes `login.css` and that the preceding commit is still `9f8e7d6`.

**Why not amend an already-pushed shared commit (2 sentences):** Amending creates a different commit ID and rewrites published history. Teammates who already based work on the old commit may have to reconcile divergent histories, so coordinate before changing shared history.

**Expected final state.** Exactly one corrected commit sits above `9f8e7d6`, and it contains `login.css`. **Precaution:** Only amend here because the commit has not been pushed.
