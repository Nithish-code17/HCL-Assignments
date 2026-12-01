# HCL Technical Assessments — Completion Report

## Overall status

- **Questions implemented:** 75 of 75.
- **Assignment 1:** 10 of 10 question-specific checks passed; Maven tests and package build succeeded.
- **Assignment 2:** 20 of 20 isolated local harness checks passed. Q09's real GitHub SSH authentication was intentionally not attempted.
- **Assignment 3:** 45 of 45 live MySQL scenarios passed; 0 failed and 0 unverified.
- **Security and cleanup:** no actual credentials were identified in the intended submissions; fake credential sentinel test data is noted below. SQL runner schemas and schema-scoped grants were cleaned up.
- **Publishing:** the workspace root is not a Git repository; no GitHub repository was created and no commit or push was made.

Verification details are recorded in the [Java test report](assignment-01-java-oops/TEST-REPORT.md), [Git test report](assignment-02-git/TEST-REPORT.md), and [SQL test report](assignment-03-sql/TEST-REPORT.md).

## Assignment 1 — Core Java OOPS

Actual commands: `mvn clean test` and `mvn clean package`, run from `assignment-01-java-oops`. Maven compiled 46 application source files with `--release 17`; 12 tests passed with 0 failures, errors, or skips. The question-specific test classes check the required sample output and alternate inputs; the suite also covers derived types, formulas, boundaries, and locale-independent US currency formatting.

Implementation status for every question in this table: **Complete**. The implementation column links each question's source package.

| Assignment | Question | Title | Implementation location | Verification | Known limitation |
|---|---|---|---|---|---|
| 1 | Q01 | Employee Salary Processing | [q01 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q01/) | PASS — question-specific JUnit test | Java 17 runtime not available; built/tested with JDK 25 targeting release 17. |
| 1 | Q02 | Banking Account Management | [q02 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q02/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q03 | Online Payment Processing | [q03 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q03/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q04 | Vehicle Rental System | [q04 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q04/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q05 | Employee Performance Bonus | [q05 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q05/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q06 | Food Delivery Order | [q06 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q06/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q07 | Employee Access and Permission System | [q07 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q07/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q08 | Online Course Fee Calculation | [q08 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q08/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q09 | Hospital Billing System | [q09 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q09/) | PASS — question-specific JUnit test | Same Java runtime limitation. |
| 1 | Q10 | E-Commerce Product Pricing | [q10 package](assignment-01-java-oops/src/main/java/com/hcl/assessment/q10/) | PASS — question-specific JUnit test | Same Java runtime limitation. |

The audit checked required class and method names, inheritance, abstraction, interfaces, overriding, overloading, runtime polymorphism, calculations, console formats, no-prompt behavior, sample outputs, and independent `Main` classes. No question-specific issue remains.

## Assignment 2 — Git Scenario-Based Assessment

The PowerShell 5.1 harness passed Q01–Q20 (20 passed, 0 failed) using isolated temporary repositories and local bare remotes. The harness did not contact GitHub; its scratch directory was removed. The answer documents use Bash-style commands.

Implementation status for every question in this table: **Complete**. The implementation column links the answer document containing that question.

| Assignment | Question | Title | Implementation location | Verification | Known limitation |
|---|---|---|---|---|---|
| 2 | Q01 | Starting Version Control for a Billing Project | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — isolated local harness | None specific. |
| 2 | Q02 | Configuring Identity and Making the First Commit | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — isolated local harness | None specific. |
| 2 | Q03 | Committing Only the Finished Work | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — isolated local harness | None specific. |
| 2 | Q04 | Joining a Team by Cloning the Repository | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — local clone simulation | The example external GitHub repository was not contacted. |
| 2 | Q05 | Publishing a Local Project to GitHub | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — local bare-remote simulation | No actual GitHub publication or account permission check. |
| 2 | Q06 | Push Rejected: Syncing with Teammates | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — local rejected-push simulation | No actual remote was contacted. |
| 2 | Q07 | Keeping Passwords and Build Files Out of Git | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — isolated ignore-rule checks | The harness uses explicitly fake credential sentinel data only. |
| 2 | Q08 | A Password Was Already Committed | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — local untracking simulation | No actual credentials or remote repository were used. |
| 2 | Q09 | Moving from HTTPS to SSH | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PARTIAL — SSH-form remote URL checked locally | SSH key generation, GitHub key registration, and external authentication were not attempted. |
| 2 | Q10 | Fixing the Last Commit Before Pushing | [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md) | PASS — isolated amend/history checks | No actual remote was contacted. |
| 2 | Q11 | Building a Feature Without Touching main | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — isolated local harness | None specific. |
| 2 | Q12 | Renaming and Cleaning Up Branches | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — local branch/remote simulation | No real branches or remotes were changed. |
| 2 | Q13 | Merging a Finished Feature in a Straight Line | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — fast-forward state verified | None specific. |
| 2 | Q14 | Merging Parallel Work with a Merge Commit | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — merge commit verified locally | None specific. |
| 2 | Q15 | Resolving a Merge Conflict in the Website Title | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — conflict and merge completion verified | None specific. |
| 2 | Q16 | Cancelling a Risky Merge | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — abort and pre-merge state verified | None specific. |
| 2 | Q17 | Rebasing a Feature onto the Latest main | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — rebase and commit order verified | None specific. |
| 2 | Q18 | Conflict in the Middle of a Rebase | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — conflict resolution and continuation verified | None specific. |
| 2 | Q19 | Merge or Rebase on a Shared Branch? | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — local collaborator simulation | No shared external branch was changed. |
| 2 | Q20 | Release Week: Feature Branch to Production | [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md) | PASS — full local release workflow | No real production branch or remote was changed. |

## Assignment 3 — SQL Practice

The secure Python runner executed all 45 scenarios against MySQL Server 8.4.9 using the configured login paths. Each scenario used an isolated random schema, compared actual results with expected outputs, and cleaned up its own schema. Final result: 45 passed, 0 failed, 0 unverified. It verified that all 45 runner-created schemas were dropped and no test-account grants remained on them.

Implementation status for every question in this table: **Complete**. The implementation column links each standalone SQL solution.

| Assignment | Question | Title | Implementation location | Verification | Known limitation |
|---|---|---|---|---|---|
| 3 | Q01 | College Course Catalog | [SQL solution](assignment-03-sql/01-create-table/Q01-college-course-catalog.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q02 | Hospital Patient Records | [SQL solution](assignment-03-sql/01-create-table/Q02-hospital-patient-records.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q03 | Employee Management | [SQL solution](assignment-03-sql/01-create-table/Q03-employee-management.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q04 | Online Product Catalog | [SQL solution](assignment-03-sql/01-create-table/Q04-online-product-catalog.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q05 | Library Member Registration | [SQL solution](assignment-03-sql/01-create-table/Q05-library-member-registration.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q06 | Bank Account Management | [SQL solution](assignment-03-sql/01-create-table/Q06-bank-account-management.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q07 | Employee Attendance System | [SQL solution](assignment-03-sql/01-create-table/Q07-employee-attendance-system.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q08 | Customer and Order Management | [SQL solution](assignment-03-sql/01-create-table/Q08-customer-and-order-management.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q09 | Department and Employee Management | [SQL solution](assignment-03-sql/01-create-table/Q09-department-and-employee-management.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q10 | Student Course Enrollment System | [SQL solution](assignment-03-sql/01-create-table/Q10-student-course-enrollment-system.sql) | PASS — live MySQL DDL/constraints | None reported. |
| 3 | Q11 | College Course Registration | [SQL solution](assignment-03-sql/02-insert-into/Q11-college-course-registration.sql) | PASS — live MySQL insert/output comparison | None reported. |
| 3 | Q12 | Hospital Patient Registration | [SQL solution](assignment-03-sql/02-insert-into/Q12-hospital-patient-registration.sql) | PASS — live MySQL insert/output comparison | None reported. |
| 3 | Q13 | Employee Salary Records | [SQL solution](assignment-03-sql/02-insert-into/Q13-employee-salary-records.sql) | PASS — live MySQL insert/output comparison | None reported. |
| 3 | Q14 | Bank Account Registration | [SQL solution](assignment-03-sql/02-insert-into/Q14-bank-account-registration.sql) | PASS — live MySQL insert/output comparison | None reported. |
| 3 | Q15 | Student Course Enrollment | [SQL solution](assignment-03-sql/02-insert-into/Q15-student-course-enrollment.sql) | PASS — live MySQL insert/output comparison | None reported. |
| 3 | Q16 | Find Active Employees | [SQL solution](assignment-03-sql/03-select-queries/Q16-find-active-employees.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q17 | Find Employees from Selected Departments | [SQL solution](assignment-03-sql/03-select-queries/Q17-find-employees-from-selected-departments.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q18 | Find Products Within a Price Range | [SQL solution](assignment-03-sql/03-select-queries/Q18-find-products-within-a-price-range.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q19 | Find Customers by Name Pattern | [SQL solution](assignment-03-sql/03-select-queries/Q19-find-customers-by-name-pattern.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q20 | Find Employees Within Salary Range and Department | [SQL solution](assignment-03-sql/03-select-queries/Q20-find-employees-within-salary-range-and-department.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q21 | Find Products by Category and Name Pattern | [SQL solution](assignment-03-sql/03-select-queries/Q21-find-products-by-category-and-name-pattern.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q22 | Find Orders Within Amount Range | [SQL solution](assignment-03-sql/03-select-queries/Q22-find-orders-within-amount-range.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q23 | Find Customers by City and Name Pattern | [SQL solution](assignment-03-sql/03-select-queries/Q23-find-customers-by-city-and-name-pattern.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q24 | Find Employees Using Multiple Conditions | [SQL solution](assignment-03-sql/03-select-queries/Q24-find-employees-using-multiple-conditions.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q25 | Find Suitable Products for a Promotion | [SQL solution](assignment-03-sql/03-select-queries/Q25-find-suitable-products-for-a-promotion.sql) | PASS — live MySQL result comparison | None reported. |
| 3 | Q26 | Correct Patient Contact Number | [SQL solution](assignment-03-sql/04-update-queries/Q26-correct-patient-contact-number.sql) | PASS — before/after state compared | None reported. |
| 3 | Q27 | Update Employee Department | [SQL solution](assignment-03-sql/04-update-queries/Q27-update-employee-department.sql) | PASS — before/after state compared | None reported. |
| 3 | Q28 | Increase Product Price | [SQL solution](assignment-03-sql/04-update-queries/Q28-increase-product-price.sql) | PASS — before/after state compared | None reported. |
| 3 | Q29 | Update Delivery Charges | [SQL solution](assignment-03-sql/04-update-queries/Q29-update-delivery-charges.sql) | PASS — before/after state compared | None reported. |
| 3 | Q30 | Upgrade Customer Membership | [SQL solution](assignment-03-sql/04-update-queries/Q30-upgrade-customer-membership.sql) | PASS — before/after state compared | None reported. |
| 3 | Q31 | Update Library Book Availability | [SQL solution](assignment-03-sql/04-update-queries/Q31-update-library-book-availability.sql) | PASS — before/after state compared | None reported. |
| 3 | Q32 | Update Employee Bonus | [SQL solution](assignment-03-sql/04-update-queries/Q32-update-employee-bonus.sql) | PASS — before/after state compared | None reported. |
| 3 | Q33 | Update Flight Status | [SQL solution](assignment-03-sql/04-update-queries/Q33-update-flight-status.sql) | PASS — before/after state compared | None reported. |
| 3 | Q34 | Update Employee Designation and Salary | [SQL solution](assignment-03-sql/04-update-queries/Q34-update-employee-designation-and-salary.sql) | PASS — before/after state compared | None reported. |
| 3 | Q35 | Update Product Stock and Status | [SQL solution](assignment-03-sql/04-update-queries/Q35-update-product-stock-and-status.sql) | PASS — before/after state compared | None reported. |
| 3 | Q36 | INNER JOIN | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q36-inner-join-employees-and-departments.sql) | PASS — live join output compared | None reported. |
| 3 | Q37 | LEFT JOIN | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q37-left-join-customers-and-orders.sql) | PASS — unmatched records verified | None reported. |
| 3 | Q38 | GROUP BY and COUNT | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q38-group-by-and-count-employees.sql) | PASS — live aggregate compared | None reported. |
| 3 | Q39 | GROUP BY, COUNT and HAVING | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q39-group-by-count-and-having.sql) | PASS — live aggregate compared | None reported. |
| 3 | Q40 | GROUP BY and SUM | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q40-group-by-and-sum-sales.sql) | PASS — live aggregate compared | None reported. |
| 3 | Q41 | GROUP BY, AVG and HAVING | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q41-group-by-average-salary-and-having.sql) | PASS — live aggregate compared | None reported. |
| 3 | Q42 | RIGHT JOIN | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q42-right-join-departments-and-employees.sql) | PASS — unmatched departments verified | None reported. |
| 3 | Q43 | LEFT JOIN, COUNT and SUM | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q43-left-join-customer-order-summary.sql) | PASS — zero-order customer and totals verified | None reported. |
| 3 | Q44 | INNER JOIN, GROUP BY, SUM and HAVING | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q44-inner-join-department-sales-having.sql) | PASS — live aggregate compared | None reported. |
| 3 | Q45 | FULL OUTER JOIN Equivalent in MySQL | [SQL solution](assignment-03-sql/05-joins-and-aggregations/Q45-full-outer-join-equivalent.sql) | PASS — matched and unmatched rows verified | None reported. |

## Documentation and supporting files

- Root: [README.md](README.md), this report, and [.gitignore](.gitignore).
- Assignment 1: [README](assignment-01-java-oops/README.md), [test report](assignment-01-java-oops/TEST-REPORT.md), Maven project and question-specific JUnit tests.
- Assignment 2: [README](assignment-02-git/README.md), [Part 1](assignment-02-git/Part-1-Git-Fundamentals.md), [Part 2](assignment-02-git/Part-2-Branching-and-Merging.md), [command cheat sheet](assignment-02-git/Git-Command-Cheat-Sheet.md), [test report](assignment-02-git/TEST-REPORT.md), and isolated PowerShell harness.
- Assignment 3: [README](assignment-03-sql/README.md), [expected outputs](assignment-03-sql/EXPECTED-OUTPUTS.md), [test report](assignment-03-sql/TEST-REPORT.md), [SQL cheat sheet](assignment-03-sql/SQL-CHEAT-SHEET.md), 45 solution files, 55 fixture/verification SQL files, and [Python runner](assignment-03-sql/scripts/verify_assignment.py).

## Security, limitations, and submission readiness

- Root `.gitignore` excludes the reference materials, build output, classes, Python caches, environment/credential files, private-key/token patterns, MySQL local credentials/configuration, temporary files, generated artifacts, and machine-specific IDE folders. It does not exclude Java/Python source, Maven configuration, SQL solutions/fixtures, verification scripts, or documentation.
- A scan of submission text files found no private keys, common GitHub tokens, credential URLs, or unresolved credential assignments. The Git harness intentionally contains fake credential sentinel text for its `.gitignore` scenario; it is not an active credential, and its literal value is not repeated here.
- Git scenario simulations use local repositories/remotes. Actual GitHub publication, real account permissions, and Q09 external SSH authentication were not tested.
- Java was compiled for Java 17 compatibility using JDK 25; an installed Java 17 runtime was not available for a direct runtime check.
- SQL was tested against the available local MySQL 8.4.9 server.
- Original references were not changed. The workspace root remains uninitialized as Git; no repository was created on GitHub and nothing was committed or pushed.

**Readiness:** assignment content and documented checks are complete. The workspace is ready for a separate publishing stage after the user initializes the root repository and reviews the intentional limitations above.
