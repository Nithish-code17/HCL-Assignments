# Assignment 2 — Test Report

## Summary

- **Questions completed:** 20 of 20.
- **Local scenario checks:** 20 passed, 0 failed on the final QA rerun (2026-11-30).
- **Test framework:** `demonstrations/Verify-GitScenarios.ps1`, run with PowerShell 5.1 and Git 2.55.0.
- **Repository isolation:** Every scenario creates its own temporary repository; remote workflows use local bare repositories. Each test repository has its own identity (`HCL Scenario Test` / `hcl-scenario@example.invalid`, with scenario-specific local identities where needed). No global Git configuration was changed.
- **Cleanup:** The script creates its unique scratch tree under `demonstrations` and removes it in a `finally` block. No system temporary directory is used. It does not initialize or change the `HCL-Assignments` root as a Git repository.

## Final QA rerun

Executed successfully with PowerShell 5.1.26100.9711 and Git 2.55.0.windows.3:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\HCL-Assignments\assignment-02-git\demonstrations\Verify-GitScenarios.ps1"
```

Actual result: `PASS Q01` through `PASS Q20`, including the explicit Q09 note that SSH key generation, key registration, and GitHub SSH authentication are not run; final summary `Passed: 20; Failed: 0`; process exit code 0. The assignment directory's top-level entries were unchanged after the run, and the per-run scratch folder was removed. The bypass applied to this PowerShell process only.

## Question-wise validation

| Question | Validation status | Practical check |
|---|---|---|
| Q01 | PASS | Initialized `main`; confirmed `billing.c`, `utils.c`, and `README.md` are untracked. |
| Q02 | PASS | Used repository-local Arjun identity; verified commit author, email, message, and two staged files. |
| Q03 | PASS | Verified only `attendance.py` and `report.py` entered the commit and `notes.txt` remained modified. |
| Q04 | PASS (local simulation) | Cloned a local bare remote into a custom `inventory` directory and inspected its history and `origin`. |
| Q05 | PASS (local simulation) | Pushed three commits to a local bare remote and verified `main` tracks `origin/main`. |
| Q06 | PASS (local simulation) | Reproduced a non-fast-forward push rejection; fetched, reviewed remote-only commits, merged, and pushed successfully. |
| Q07 | PASS | Confirmed `.gitignore` hides `config.env`, `build/`, `debug.log`, and `error.log`, while `audit.log` remains stageable and tracked. |
| Q08 | PASS (local simulation) | Removed `config.env` from the index with `--cached`, retained the working copy, committed, and pushed to a local bare remote. |
| Q09 | PARTIAL / SAFETY LIMITATION | Verified only the SSH-form `origin` URL in an isolated repository. Key generation, GitHub key registration, and SSH authentication were not attempted. |
| Q10 | PASS | Amended the unpublished commit, verified corrected message and `login.css`, and confirmed history still has two commits. |
| Q11 | PASS | Created and switched to `feature/search`; confirmed local branch state. |
| Q12 | PASS (local simulation) | Renamed `featur/login`, safely deleted merged local `feature/signup`, and deleted its local-bare-remote branch. |
| Q13 | PASS | Fast-forwarded `main`; verified the result has no merge commit. |
| Q14 | PASS | Created a `--no-ff` merge and verified the merge commit has two parents and the specified message. |
| Q15 | PASS | Produced a title conflict, resolved it to `TechSoft Student Portal`, and completed the merge. |
| Q16 | PASS | Produced conflicts in all three named files, aborted the merge, and verified the pre-merge `main` commit and clean status. |
| Q17 | PASS | Rebased feature commits after C3/C4 and fast-forwarded `main`; verified commit order C1, C2, C3, C4, P1, P2. |
| Q18 | PASS | Reproduced the rebase conflict, resolved the line to `#define DISCOUNT_RATE 15`, continued, and verified the feature is based on `main`. |
| Q19 | PASS (local simulation) | Merged updated remote `main` into a shared feature branch, pushed without rewriting, and verified a second collaborator could fast-forward. |
| Q20 | PASS (local simulation) | Reproduced the invoice conflict, retained both changes, pushed the feature, synchronized local `main` with `origin/main`, created and pushed the visible merge commit, then deleted the local and remote feature branches. |

## Commands actually executed

The verification harness was run using this process-scoped execution-policy bypass (the machine's policy was not changed):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\HCL-Assignments\assignment-02-git\demonstrations\Verify-GitScenarios.ps1"
```

The final successful run printed `PASS Q01` through `PASS Q20`, followed by `Passed: 20; Failed: 0`.

The harness used local Git operations covering:

- `git init`, repository-local `git config`, `git status`, `git add`, `git diff`, and `git commit`.
- `git clone` to a custom directory; local bare remotes; `git remote`, `git fetch`, `git log`, `git push`, and upstream tracking.
- An expected rejected push followed by fetch, review, merge, and successful push.
- `.gitignore` and exception handling, `git rm --cached`, amended commits, and commit/history inspection.
- Branch creation/switching, renaming, safe local deletion, local remote-branch deletion, fast-forward merge, explicit merge commits, merge conflict resolution, merge abort, rebase, rebase conflict continuation, and shared-branch merge strategy.
- The complete Q20 release order, including `git pull --ff-only origin main` before the final merge and push.

## Failed checks and corrections

The first attempt to run the `.ps1` file directly was blocked by the current PowerShell execution policy; the script was then run with a process-only bypass. Earlier harness issues involving normal Git stderr output and a Q16 pre-merge assertion were corrected. During this final audit, a new Q02 file-list assertion initially omitted `--root`, which made Git's root-commit file list appear empty; the assertion was corrected. The final complete run passed all 20 scenarios; no failed scenario remains.

## Scenarios not proven by local simulation

- Q04 used a local bare repository instead of connecting to `https://github.com/techsoft/inventory-system.git`.
- Q05, Q06, Q08, Q12, Q19, and Q20 used local bare remotes. Their successful push/fetch/clone behavior does **not** prove publication to a GitHub account or permissions on any real remote.
- Q09 did **not** generate an SSH key, start a real GitHub SSH session, or verify account-side key registration. Those require a user's credentials/account action and are intentionally excluded.
- No command was run against the example external GitHub repositories. The assessment's scenario commands are instructional examples only.

## Known limitations

- These are controlled local simulations, not a substitute for reviewing the real repository's status, branch protection, remote permissions, or team coordination.
- The verification harness validates the required Git state transitions; it does not validate application behavior in the assignment's sample source files.
- The harness expects a working Git CLI and PowerShell 5.1+; on a system that blocks unsigned scripts, use a temporary process-scoped execution-policy bypass rather than changing persistent policy.
