-- Q17: Find Employees from Selected Departments
SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
ORDER BY employee_id;
