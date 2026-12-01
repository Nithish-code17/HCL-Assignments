-- Q42: RIGHT JOIN
SELECT e.employee_name, d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON d.department_id = e.department_id
ORDER BY d.department_id, e.employee_id;
