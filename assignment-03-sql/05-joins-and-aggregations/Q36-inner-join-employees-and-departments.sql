-- Q36: INNER JOIN
SELECT e.employee_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON d.department_id = e.department_id
ORDER BY e.employee_id;
