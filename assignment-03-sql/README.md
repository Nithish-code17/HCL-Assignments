# Assignment 3 — SQL Practice

## Overview

This project contains all 45 MySQL 8.0+ assessment solutions, isolated sample-data fixtures, a repeatable verification runner, expected outputs, and a beginner-friendly cheat sheet. Questions are run independently: each automated test creates a fresh schema named `hcl_a3_<run-id>_qNN`, never reuses or overwrites an existing schema, and drops only schemas it created unless `--keep-schemas` is selected.

The original assignment and ER diagrams remain unchanged in `..\references\`.

## All questions and solution files

### CREATE TABLE — Q01–Q10

| Question | Title | Solution |
|---|---|---|
| Q01 | College Course Catalog | [Q01-college-course-catalog.sql](01-create-table/Q01-college-course-catalog.sql) |
| Q02 | Hospital Patient Records | [Q02-hospital-patient-records.sql](01-create-table/Q02-hospital-patient-records.sql) |
| Q03 | Employee Management | [Q03-employee-management.sql](01-create-table/Q03-employee-management.sql) |
| Q04 | Online Product Catalog | [Q04-online-product-catalog.sql](01-create-table/Q04-online-product-catalog.sql) |
| Q05 | Library Member Registration | [Q05-library-member-registration.sql](01-create-table/Q05-library-member-registration.sql) |
| Q06 | Bank Account Management | [Q06-bank-account-management.sql](01-create-table/Q06-bank-account-management.sql) |
| Q07 | Employee Attendance System | [Q07-employee-attendance-system.sql](01-create-table/Q07-employee-attendance-system.sql) |
| Q08 | Customer and Order Management | [Q08-customer-and-order-management.sql](01-create-table/Q08-customer-and-order-management.sql) |
| Q09 | Department and Employee Management | [Q09-department-and-employee-management.sql](01-create-table/Q09-department-and-employee-management.sql) |
| Q10 | Student Course Enrollment System | [Q10-student-course-enrollment-system.sql](01-create-table/Q10-student-course-enrollment-system.sql) |

### INSERT INTO — Q11–Q15

| Question | Title | Solution |
|---|---|---|
| Q11 | College Course Registration | [Q11-college-course-registration.sql](02-insert-into/Q11-college-course-registration.sql) |
| Q12 | Hospital Patient Registration | [Q12-hospital-patient-registration.sql](02-insert-into/Q12-hospital-patient-registration.sql) |
| Q13 | Employee Salary Records | [Q13-employee-salary-records.sql](02-insert-into/Q13-employee-salary-records.sql) |
| Q14 | Bank Account Registration | [Q14-bank-account-registration.sql](02-insert-into/Q14-bank-account-registration.sql) |
| Q15 | Student Course Enrollment | [Q15-student-course-enrollment.sql](02-insert-into/Q15-student-course-enrollment.sql) |

### SELECT with filtering — Q16–Q25

| Question | Title | Solution |
|---|---|---|
| Q16 | Find Active Employees | [Q16-find-active-employees.sql](03-select-queries/Q16-find-active-employees.sql) |
| Q17 | Find Employees from Selected Departments | [Q17-find-employees-from-selected-departments.sql](03-select-queries/Q17-find-employees-from-selected-departments.sql) |
| Q18 | Find Products Within a Price Range | [Q18-find-products-within-a-price-range.sql](03-select-queries/Q18-find-products-within-a-price-range.sql) |
| Q19 | Find Customers by Name Pattern | [Q19-find-customers-by-name-pattern.sql](03-select-queries/Q19-find-customers-by-name-pattern.sql) |
| Q20 | Find Employees Within Salary Range and Department | [Q20-find-employees-within-salary-range-and-department.sql](03-select-queries/Q20-find-employees-within-salary-range-and-department.sql) |
| Q21 | Find Products by Category and Name Pattern | [Q21-find-products-by-category-and-name-pattern.sql](03-select-queries/Q21-find-products-by-category-and-name-pattern.sql) |
| Q22 | Find Orders Within Amount Range | [Q22-find-orders-within-amount-range.sql](03-select-queries/Q22-find-orders-within-amount-range.sql) |
| Q23 | Find Customers by City and Name Pattern | [Q23-find-customers-by-city-and-name-pattern.sql](03-select-queries/Q23-find-customers-by-city-and-name-pattern.sql) |
| Q24 | Find Employees Using Multiple Conditions | [Q24-find-employees-using-multiple-conditions.sql](03-select-queries/Q24-find-employees-using-multiple-conditions.sql) |
| Q25 | Find Suitable Products for a Promotion | [Q25-find-suitable-products-for-a-promotion.sql](03-select-queries/Q25-find-suitable-products-for-a-promotion.sql) |

### UPDATE — Q26–Q35

| Question | Title | Solution |
|---|---|---|
| Q26 | Correct Patient Contact Number | [Q26-correct-patient-contact-number.sql](04-update-queries/Q26-correct-patient-contact-number.sql) |
| Q27 | Update Employee Department | [Q27-update-employee-department.sql](04-update-queries/Q27-update-employee-department.sql) |
| Q28 | Increase Product Price | [Q28-increase-product-price.sql](04-update-queries/Q28-increase-product-price.sql) |
| Q29 | Update Delivery Charges | [Q29-update-delivery-charges.sql](04-update-queries/Q29-update-delivery-charges.sql) |
| Q30 | Upgrade Customer Membership | [Q30-upgrade-customer-membership.sql](04-update-queries/Q30-upgrade-customer-membership.sql) |
| Q31 | Update Library Book Availability | [Q31-update-library-book-availability.sql](04-update-queries/Q31-update-library-book-availability.sql) |
| Q32 | Update Employee Bonus | [Q32-update-employee-bonus.sql](04-update-queries/Q32-update-employee-bonus.sql) |
| Q33 | Update Flight Status | [Q33-update-flight-status.sql](04-update-queries/Q33-update-flight-status.sql) |
| Q34 | Update Employee Designation and Salary | [Q34-update-employee-designation-and-salary.sql](04-update-queries/Q34-update-employee-designation-and-salary.sql) |
| Q35 | Update Product Stock and Status | [Q35-update-product-stock-and-status.sql](04-update-queries/Q35-update-product-stock-and-status.sql) |

### Joins and aggregations — Q36–Q45

| Question | Title | Solution |
|---|---|---|
| Q36 | INNER JOIN | [Q36-inner-join-employees-and-departments.sql](05-joins-and-aggregations/Q36-inner-join-employees-and-departments.sql) |
| Q37 | LEFT JOIN | [Q37-left-join-customers-and-orders.sql](05-joins-and-aggregations/Q37-left-join-customers-and-orders.sql) |
| Q38 | GROUP BY and COUNT | [Q38-group-by-and-count-employees.sql](05-joins-and-aggregations/Q38-group-by-and-count-employees.sql) |
| Q39 | GROUP BY, COUNT and HAVING | [Q39-group-by-count-and-having.sql](05-joins-and-aggregations/Q39-group-by-count-and-having.sql) |
| Q40 | GROUP BY and SUM | [Q40-group-by-and-sum-sales.sql](05-joins-and-aggregations/Q40-group-by-and-sum-sales.sql) |
| Q41 | GROUP BY, AVG and HAVING | [Q41-group-by-average-salary-and-having.sql](05-joins-and-aggregations/Q41-group-by-average-salary-and-having.sql) |
| Q42 | RIGHT JOIN | [Q42-right-join-departments-and-employees.sql](05-joins-and-aggregations/Q42-right-join-departments-and-employees.sql) |
| Q43 | LEFT JOIN, COUNT and SUM | [Q43-left-join-customer-order-summary.sql](05-joins-and-aggregations/Q43-left-join-customer-order-summary.sql) |
| Q44 | INNER JOIN, GROUP BY, SUM and HAVING | [Q44-inner-join-department-sales-having.sql](05-joins-and-aggregations/Q44-inner-join-department-sales-having.sql) |
| Q45 | FULL OUTER JOIN Equivalent in MySQL | [Q45-full-outer-join-equivalent.sql](05-joins-and-aggregations/Q45-full-outer-join-equivalent.sql) |

## Concepts covered

- DDL: `CREATE TABLE`, data types, primary keys, foreign keys, `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT`.
- DML: explicit-column `INSERT`, multi-row inserts, and conditional `UPDATE`.
- Filtering: `WHERE`, `IN`, inclusive `BETWEEN`, `LIKE`, and correctly grouped boolean conditions.
- Relational queries: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`, and `COALESCE`.
- MySQL FULL JOIN equivalent: a `LEFT JOIN` plus `UNION ALL` with only unmatched rows from the opposite side.

See [EXPECTED-OUTPUTS.md](EXPECTED-OUTPUTS.md) for result tables and [SQL-CHEAT-SHEET.md](SQL-CHEAT-SHEET.md) for explanations and examples.

## Secure setup and execution

The runner does not accept a password as a command-line argument, read a password from a project file, or print credentials. For least privilege, create a dedicated local test account first:

1. Open MySQL Workbench and connect to the local `MySQL84` server as the administrator.
2. Select **Server > Users and Privileges**, then **Add Account**.
3. Set **Login Name** to `hcl_assignment3` and **Limit to Hosts Matching** to `localhost`.
4. On **Login**, choose the default strong authentication method and enter a new password directly into Workbench's password fields.
5. On **Administrative Roles**, grant no roles. On **Schema Privileges**, leave global/schema privileges empty; the runner's administrator login temporarily grants only `CREATE`, `INDEX`, `INSERT`, `REFERENCES`, `SELECT`, and `UPDATE` on each fresh test schema, then revokes those schema-scoped privileges during cleanup.
6. Click **Apply**.

Then configure two encrypted client login paths in PowerShell. These commands prompt privately; do not append a password to either command:

```powershell
mysql_config_editor set --login-path=hcl_assignment3_admin --host=localhost --user=root --password
mysql_config_editor set --login-path=hcl_assignment3 --host=localhost --user=hcl_assignment3 --password
```

For each command, enter the corresponding account password only at `Enter password:`. MySQL stores these login paths in the user-profile configuration outside this project. You can verify each without exposing a password:

```powershell
mysql --login-path=hcl_assignment3_admin --host=localhost --port=3306 -e "SELECT VERSION();"
mysql --login-path=hcl_assignment3 --host=localhost --port=3306 -e "SELECT VERSION();"
```

From `assignment-03-sql`, run all 45 isolated scenarios:

```powershell
python .\scripts\verify_assignment.py
```

The runner:

1. Confirms `SELECT VERSION()` through both login paths.
2. Uses the administrator login only to create/drop a random question-specific schema and temporarily grant/revoke the required `CREATE`, `INDEX`, `INSERT`, `REFERENCES`, `SELECT`, and `UPDATE` privileges on that exact schema for `hcl_assignment3`@`localhost`. `CREATE DATABASE` fails rather than overwriting if a name somehow already exists.
3. Uses the restricted test account to create fixture data, execute the matching solution, and compare actual rows/DDL constraints to expected results.
4. Exercises required constraint failures using expected MySQL error codes.
5. Drops only the uniquely named schemas created by that run and writes the actual results to [TEST-REPORT.md](TEST-REPORT.md).

Use `--keep-schemas` only if you want to inspect the runner-created schemas afterward; the runner still revokes the test account's grants. Inspect retained schemas with the administrator account, then remove only those exact generated schemas when finished. Do not execute the `DROP DATABASE` pattern against any other database.

The SQL solution files are designed for the table state described in each question. For Questions 16–45, the runner creates the original records using isolated scripts in [test-fixtures](test-fixtures). UPDATE questions have separate before and after verification SELECTs. Never point a fixture at an unrelated application database.

## Security and source preservation

- No credentials are stored in SQL, Python, PowerShell, environment, or documentation files.
- The test data uses only the assignment's sample rows and harmless synthetic values for constraint checks.
- Fixture setup and output verification are separate from submitted solution SQL.
- Assignment 1, Assignment 2, the references, the root repository state, and GitHub are not changed by the runner.
