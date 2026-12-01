-- Q20: Find Employees Within Salary Range and Department
SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
  AND salary BETWEEN 50000.00 AND 80000.00
ORDER BY employee_id;
