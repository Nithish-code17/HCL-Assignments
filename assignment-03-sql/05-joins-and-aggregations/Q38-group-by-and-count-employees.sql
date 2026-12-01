-- Q38: GROUP BY and COUNT
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY department;
