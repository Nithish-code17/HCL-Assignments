# HCL Technical Assessments — Java OOPS, Git and MySQL

## Project overview

This workspace contains three HCL technical-assessment submissions: Core Java OOPS, scenario-based Git, and SQL Practice. It combines implementation answers with isolated verification tools and reports. The original assignment requirements and diagrams are retained under [`references/`](references/), and are excluded from submission by the root `.gitignore`.

## Assessments

| Assignment | Questions | Contents | Verification |
|---|---:|---|---|
| [Assignment 1 — Core Java OOPS](assignment-01-java-oops/README.md) | 10 | Ten independently executable Java examples organized by question package; Maven/JUnit project. | Maven tests and package build; see [Java test report](assignment-01-java-oops/TEST-REPORT.md). |
| [Assignment 2 — Git Scenario-Based Assessment](assignment-02-git/README.md) | 20 | Ten Git fundamentals scenarios and ten branching/merging scenarios, plus a command cheat sheet and disposable local-repository demonstration. | Isolated PowerShell harness; see [Git test report](assignment-02-git/TEST-REPORT.md). |
| [Assignment 3 — SQL Practice](assignment-03-sql/README.md) | 45 | DDL, inserts, filtered queries, updates, joins, aggregates, fixtures, and a secure isolated MySQL verification runner. | Local MySQL execution; see [SQL test report](assignment-03-sql/TEST-REPORT.md). |

**Total: 75 questions.** The detailed [completion report](COMPLETION-REPORT.md) lists every question, implementation location, verification status, and limitation.

## Question coverage

### Assignment 1 — Core Java OOPS

1. Employee Salary Processing
2. Banking Account Management
3. Online Payment Processing
4. Vehicle Rental System
5. Employee Performance Bonus
6. Food Delivery Order
7. Employee Access and Permission System
8. Online Course Fee Calculation
9. Hospital Billing System
10. E-Commerce Product Pricing

### Assignment 2 — Git Scenario-Based Assessment

**Git fundamentals (Q01–Q10):**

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

**Branching and merging (Q11–Q20):**

1. Building a Feature Without Touching `main`
2. Renaming and Cleaning Up Branches
3. Merging a Finished Feature in a Straight Line
4. Merging Parallel Work with a Merge Commit
5. Resolving a Merge Conflict in the Website Title
6. Cancelling a Risky Merge
7. Rebasing a Feature onto the Latest `main`
8. Conflict in the Middle of a Rebase
9. Merge or Rebase on a Shared Branch?
10. Release Week: Feature Branch to Production

### Assignment 3 — SQL Practice

**CREATE TABLE (Q01–Q10):**

1. College Course Catalog; 2. Hospital Patient Records; 3. Employee Management; 4. Online Product Catalog; 5. Library Member Registration.
6. Bank Account Management; 7. Employee Attendance System; 8. Customer and Order Management; 9. Department and Employee Management; 10. Student Course Enrollment System.

**INSERT INTO (Q11–Q15):**

11. College Course Registration; 12. Hospital Patient Registration; 13. Employee Salary Records; 14. Bank Account Registration; 15. Student Course Enrollment.

**SELECT and filtering (Q16–Q25):**

16. Find Active Employees; 17. Find Employees from Selected Departments; 18. Find Products Within a Price Range; 19. Find Customers by Name Pattern; 20. Find Employees Within Salary Range and Department.
21. Find Products by Category and Name Pattern; 22. Find Orders Within Amount Range; 23. Find Customers by City and Name Pattern; 24. Find Employees Using Multiple Conditions; 25. Find Suitable Products for a Promotion.

**UPDATE (Q26–Q35):**

26. Correct Patient Contact Number; 27. Update Employee Department; 28. Increase Product Price; 29. Update Delivery Charges; 30. Upgrade Customer Membership.
31. Update Library Book Availability; 32. Update Employee Bonus; 33. Update Flight Status; 34. Update Employee Designation and Salary; 35. Update Product Stock and Status.

**Joins and aggregations (Q36–Q45):**

36. INNER JOIN; 37. LEFT JOIN; 38. GROUP BY and COUNT; 39. GROUP BY, COUNT and HAVING; 40. GROUP BY and SUM.
41. GROUP BY, AVG and HAVING; 42. RIGHT JOIN; 43. LEFT JOIN, COUNT and SUM; 44. INNER JOIN, GROUP BY, SUM and HAVING; 45. FULL OUTER JOIN Equivalent in MySQL.

## Technologies and concepts

- **Java:** Java 17 language target, Maven, JUnit 5, classes and objects, encapsulation, inheritance, abstraction, interfaces, overriding, overloading, and runtime polymorphism.
- **Git:** local repositories, staging and commits, remotes, push/fetch, `.gitignore`, branches, merge strategies, conflict resolution, rebase, release workflow, and safe recovery.
- **MySQL:** DDL constraints, DML, `WHERE` filtering, `UPDATE`, joins, `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`, `COALESCE`, and a `UNION ALL` full-outer-join equivalent.

## Prerequisites

- JDK 17 or newer and Maven for Assignment 1.
- Git and Windows PowerShell for Assignment 2.
- Python 3, MySQL 8.0+ client/server, and the configured secure login paths for Assignment 3.
- The SQL runner expects `hcl_assignment3_admin` and `hcl_assignment3` login paths. It creates unique temporary schemas, grants only the required scoped privileges, then revokes them and removes schemas it created.

## Running and verifying

### Java

From the workspace root:

```powershell
Set-Location .\assignment-01-java-oops
mvn clean test
mvn clean package
java -cp .\target\classes com.hcl.assessment.q01.Main
```

Run a different question by replacing `q01` with `q02` through `q10`.

### Git demonstrations

```powershell
Set-Location .\assignment-02-git
powershell -NoProfile -File .\demonstrations\Verify-GitScenarios.ps1
```

The harness uses isolated temporary local repositories and does not publish to GitHub. Q09's real external SSH authentication is intentionally not verified.

### SQL scenarios

From the workspace root:

```powershell
Set-Location .\assignment-03-sql
python .\scripts\verify_assignment.py
```

The runner authenticates through MySQL client login paths; it does not accept or store passwords in project files or command arguments. It compares all question outputs and DDL checks to the expected results, then records actual results in `TEST-REPORT.md`.

## Verification summary

The final question-by-question results and limitations are recorded in [COMPLETION-REPORT.md](COMPLETION-REPORT.md) and each assignment's `TEST-REPORT.md`.

- **Java:** `mvn clean test` and `mvn clean package` succeeded; 12 JUnit tests passed with 0 failures, errors, or skips. Maven compiled 46 application source files with `--release 17`. The installed runtime is JDK 25, so a Java 17 runtime itself was not tested.
- **Git:** the isolated PowerShell harness passed all 20 local scenario checks with 0 failures. Local simulations do not prove GitHub publishing or account permissions; Q09's external SSH authentication was intentionally not attempted.
- **SQL:** all 45 scenarios passed on MySQL Server 8.4.9 with 0 failures and 0 unverified questions. The runner verified all 45 temporary schemas were removed and their test-account privileges revoked.

These are actual recorded test results, not claims that the three systems were exercised on every possible runtime or external service.

## Submission and security notes

- `references/` is excluded from Git; retain it locally for assessment cross-checking.
- Environment files, credential/key patterns, local database configuration, editor state, caches, build output, and temporary files are ignored. Source code, SQL solutions/fixtures, verification scripts, and documentation remain trackable.
- The root Git repository has not been initialized. No GitHub repository was created, and nothing was committed or pushed.
