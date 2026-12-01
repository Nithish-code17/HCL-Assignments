-- Q32: Update Employee Bonus
UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;
