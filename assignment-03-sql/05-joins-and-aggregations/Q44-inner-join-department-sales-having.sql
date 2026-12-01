-- Q44: INNER JOIN, GROUP BY, SUM and HAVING
SELECT d.department_name,
       CAST(SUM(s.amount) AS DECIMAL(12,2)) AS total_sales_amount
FROM employees AS e
INNER JOIN departments AS d
    ON d.department_id = e.department_id
INNER JOIN sales AS s
    ON s.employee_id = e.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.amount) > 50000.00
ORDER BY d.department_id;
