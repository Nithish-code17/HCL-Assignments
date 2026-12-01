# MySQL Cheat Sheet — HCL Practice

Examples use MySQL 8.0+ syntax. Run each statement in the intended test schema; inspect the target database before any data change.

## CREATE TABLE and constraints

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0),
    employment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (department_id) REFERENCES departments (department_id)
);
```

- `PRIMARY KEY` uniquely identifies a row and cannot be `NULL`.
- `FOREIGN KEY` requires a matching parent row.
- `NOT NULL` requires a value; `UNIQUE` disallows duplicate non-NULL values.
- `CHECK` validates a condition when a row is inserted or updated.
- `DEFAULT` is used when the insert omits that column (or explicitly uses `DEFAULT`).
- Create referenced parent tables before child tables.

## INSERT

List columns explicitly so the values are clear and defaults can be applied:

```sql
INSERT INTO employees (employee_id, employee_name, department_id, salary)
VALUES
    (101, 'Arun', 1, 52000.00),
    (102, 'Priya', 2, 48000.00);
```

`employment_status` is omitted, so it receives `Active`. Do not omit a mandatory column unless it has a default.

## SELECT and filtering

Select only the requested columns:

```sql
SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
  AND salary BETWEEN 50000.00 AND 80000.00;
```

- `WHERE` filters rows before grouping.
- `IN (...)` matches any listed value.
- `BETWEEN low AND high` includes both boundaries.
- `LIKE 'A%'` begins with A; `LIKE '%a'` ends with a; `LIKE '%Pro%'` contains Pro.
- `%` matches any number of characters; `_` matches one character.
- Parenthesize `OR` conditions to make precedence explicit:

```sql
WHERE category IN ('Electronics', 'Accessories')
  AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');
```

Use `ORDER BY` when deterministic output order is needed.

## UPDATE safely

First inspect the target set, then update with the same predicate:

```sql
SELECT product_id, category, price
FROM products
WHERE category = 'Laptop';

UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';

SELECT product_id, category, price
FROM products
ORDER BY product_id;
```

An `UPDATE` without `WHERE` changes every row. Use transactions where appropriate and verify both updated and unaffected rows.

## JOINs

### INNER JOIN — matching rows only

```sql
SELECT e.employee_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON d.department_id = e.department_id;
```

### LEFT JOIN — keep every left-side row

```sql
SELECT c.customer_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id;
```

Customers without orders remain in the output with `NULL` order columns.

### RIGHT JOIN — keep every right-side row

```sql
SELECT e.employee_name, d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON d.department_id = e.department_id;
```

Departments without employees remain in the output with a `NULL` employee.

### FULL OUTER JOIN equivalent in MySQL

MySQL has no native `FULL OUTER JOIN`. Combine a left join with unmatched right-side rows; `UNION ALL` keeps all rows without duplicating matched rows:

```sql
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
UNION ALL
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM orders AS o
LEFT JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
```

## GROUP BY and aggregate functions

```sql
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;
```

- `COUNT(*)` counts rows. With a `LEFT JOIN`, use `COUNT(child_id)` so the unmatched placeholder row does not count as a child record.
- `SUM(amount)` adds values; `AVG(salary)` calculates an average.
- `HAVING` filters groups after aggregation; `WHERE` filters rows before grouping.
- `COALESCE(value, 0)` replaces `NULL` with zero.
- Format monetary results to two decimals with an exact decimal cast where suitable:

```sql
CAST(COALESCE(SUM(o.amount), 0.00) AS DECIMAL(12,2)) AS total_spending
```

Example customer summary:

```sql
SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       CAST(COALESCE(SUM(o.amount), 0.00) AS DECIMAL(12,2)) AS total_spending
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name;
```

## Verify schema and query results

```sql
SHOW CREATE TABLE employees;
DESCRIBE employees;
SELECT * FROM employees ORDER BY employee_id;
```

For automated checks, compare the actual row set, including `NULL`s and boundary values, with the expected output. Do not treat successful parsing alone as proof that a query returns the right records.

## Secure local MySQL use

- Use `mysql_config_editor` and a private interactive password prompt; never put passwords in SQL files or command arguments.
- The SQL runner uses separate administrator and restricted tester login paths. The administrator grants only the current generated test schema to `hcl_assignment3`@`localhost`, then revokes that schema grant during cleanup.
- Review the active schema before running destructive statements. The verification runner refuses schema-name collisions and drops only schemas it created.
