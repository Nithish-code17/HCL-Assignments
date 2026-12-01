-- Q16: Find Active Employees
SELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active'
ORDER BY employee_id;
