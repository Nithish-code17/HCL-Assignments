# Part 2 — Branching and Merging

Commands are Bash-style and assume Git 2.28 or later, a clean working tree unless stated otherwise, and the scenario's branch names. Resolve conflicts in the named files before continuing.

## Q11 — Building a Feature Without Touching main

**Scenario.** Anitha must work on search separately while `main` remains stable.

**Commands**

```bash
git switch -c feature/search
git branch --show-current
git branch
```

`switch -c` creates and checks out the branch in one operation. The next commands confirm the current branch and list local branches.

**Expected final state.** `feature/search` is current; both `main` and `feature/search` exist locally. No change has been made to `main`.

## Q12 — Renaming and Cleaning Up Branches

**Scenario.** Rename misspelled `featur/login`; safely delete merged `feature/signup` locally and remotely.

**Commands**

```bash
git branch -m featur/login feature/login
git branch -d feature/signup
git push origin --delete feature/signup
git branch --list
git branch -r
```

`branch -m` renames the local branch. `branch -d` refuses to remove a branch not fully merged; the remote deletion removes only `origin/feature/signup`.

**Expected final state.** Local `feature/login` remains; `feature/signup` is absent locally and remotely. **Precaution:** Do not replace `-d` with `-D` unless forced deletion has been explicitly reviewed and approved.

## Q13 — Merging a Finished Feature in a Straight Line

**Scenario.** `main` is at C2 and `feature/search` is at C4 with C3/C4 ahead; no one advanced `main`.

**Commands**

```bash
git switch main
git merge --ff-only feature/search
git log --oneline --graph --decorate
```

`--ff-only` moves `main` forward only when a fast-forward is possible; it refuses to create a merge commit or reconcile divergent branches.

**Expected final state.** `main` points to C4 and the history is one straight line: C1, C2, C3, C4.

## Q14 — Merging Parallel Work with a Merge Commit

**Scenario.** Vikram advanced `main` (C3) while Lakshmi made C4/C5 on `feature/reports`; they changed different files.

**Commands**

```bash
git switch main
git merge --no-ff -m "Merge feature/reports into main" feature/reports
git log --oneline --graph --decorate
```

`--no-ff` explicitly creates a merge commit even if Git could fast-forward. `-m` supplies the exact required merge message.

**Expected final state.** `main` contains both lines of work and a two-parent merge commit with message `Merge feature/reports into main`.

## Q15 — Resolving a Merge Conflict in the Website Title

**Scenario.** Vikram's `main` title conflicts with Lakshmi's `feature/footer`; the agreed title is `TechSoft Student Portal`.

**Commands to begin and inspect**

```bash
git switch main
git merge feature/footer
git diff --name-only --diff-filter=U
```

Replace the conflicted portion in `index.html` with exactly:

```html
<title>TechSoft Student Portal</title>
```

Then stage and finish the merge:

```bash
git add index.html
git status
git commit --no-edit
```

`git diff --name-only --diff-filter=U` lists unmerged paths. Editing removes conflict markers and keeps the agreed line; staging marks the resolution, and `git commit` completes the merge.

**Expected final state.** `index.html` contains only the agreed title, no conflict markers remain, and the histories join in a merge commit.

## Q16 — Cancelling a Risky Merge

**Scenario.** A merge of `feature/payment` into `main` conflicts in `cart.c`, `payment.c`, and `orders.c`; none of the conflicted files has been edited.

**Commands**

```bash
git diff --name-only --diff-filter=U
git merge --abort
git status --short
```

The first command lists only unmerged files. `merge --abort` returns to the pre-merge state while the merge is in progress; final status verifies the clean working tree.

**Expected final state.** `main` points to its pre-merge commit and the working tree is clean. **Precaution:** This scenario states that conflicted files were not edited; inspect and preserve any unrelated work before aborting in a real repository.

## Q17 — Rebasing a Feature onto the Latest main

**Scenario.** `main` has C1–C4; unpublished `feature/profile` has P1/P2 based on C2 and must be replayed on C4.

**Commands**

```bash
git switch feature/profile
git rebase main
git log --oneline --graph --decorate
git switch main
git merge --ff-only feature/profile
git log --oneline --graph --decorate
```

`rebase main` replays the feature commits after current `main`. The first log verifies the new base; switching back and using `--ff-only` advances `main` without an extra merge commit.

**Expected final state.** A single line: C1, C2, C3, C4, then rebased copies of P1 and P2. **Precaution:** The feature is unpublished, so rewriting its commits does not disrupt teammates.

## Q18 — Conflict in the Middle of a Rebase

**Scenario.** While rebasing `feature/discount`, `pricing.c` conflicts: main has 10, the feature has 15, and the business decision is 15.

**Resolved line in `pricing.c`**

```c
#define DISCOUNT_RATE 15
```

**Commands to continue**

```bash
git add pricing.c
git rebase --continue
```

If Ishita instead cancels the entire in-progress rebase:

```bash
git rebase --abort
```

Stage the edited file to mark the conflict resolved; `rebase --continue` replays remaining commits. `rebase --abort` restores the branch to its pre-rebase state.

**Expected final state.** On successful continuation, `feature/discount` is based on the latest `main` and `pricing.c` sets the rate to 15.

## Q19 — Merge or Rebase on a Shared Branch?

**Scenario.** `feature/api` is pushed and actively used by Arun and Kavya; `main` has moved forward.

**Decision (3 sentences):** Merge `main` into `feature/api` because three developers already share commits on that branch. A rebase would replace those commit IDs and make collaborators reconcile rewritten history. A normal merge preserves the commits everyone already has.

**Commands**

```bash
git fetch origin
git log --oneline HEAD..origin/main
git merge origin/main
git push origin feature/api
```

Fetching and reviewing precede the merge; pushing publishes the merge result without rewriting shared commits. Resolve conflicts and coordinate with the team if the merge pauses.

**Expected final state.** `feature/api` contains its existing shared history plus the latest `origin/main`, and the merge is pushed. **Precaution:** Do not force-push or rebase a branch teammates are actively using.

## Q20 — Release Week: Feature Branch to Production

**Scenario.** Build `invoice.c` on `feature/invoice`, incorporate a teammate's conflicting remote `main` change while retaining both changes, publish the feature, merge it visibly into an up-to-date `main`, push, and delete the feature branch.

**Commands in execution order**

```bash
# Start from the clean, synchronized main branch.
git switch main
git switch -c feature/invoice

# Implement the invoice generation change in invoice.c, then:
git add invoice.c
git commit -m "Add invoice generation"

# Bring down the teammate's main change without changing this branch yet.
git fetch origin
git merge origin/main
git diff --name-only --diff-filter=U
```

Resolve `invoice.c` by keeping both the invoice-generation change and teammate's conflicting change; remove all conflict markers. Then finish the feature-branch merge:

```bash
git add invoice.c
git commit -m "Merge origin/main into feature/invoice"
git push -u origin feature/invoice
```

**Synchronize local `main` with the latest remote `main` before final feature integration:**

```bash
git switch main
git fetch origin
git pull --ff-only origin main
git merge --no-ff -m "Merge feature/invoice into main" feature/invoice
git push origin main
```

Once the remote `main` push succeeds, delete the feature branch both locally and remotely:

```bash
git branch -d feature/invoice
git push origin --delete feature/invoice
git status
git branch --list
git branch -r
```

`fetch` obtains the teammate's change; merging `origin/main` into the feature branch resolves its conflict before publication. The later `pull --ff-only origin main` explicitly synchronizes local `main` before the visible no-fast-forward release merge, preventing the release from starting from a stale local branch. `branch -d` is safe after the feature is merged.

**Expected final state.** `origin/main` contains the teammate's update and invoice feature, joined by a visible merge commit; `invoice.c` retains both changes; `feature/invoice` is deleted locally and remotely. **Precautions:** Confirm the conflict resolution preserves both intended changes, verify the `main` update and merge graph before pushing, and do not delete the feature branch until the release push succeeds.
