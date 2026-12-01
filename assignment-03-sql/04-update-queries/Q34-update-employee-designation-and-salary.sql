-- Q34: Update Employee Designation and Salary
UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
  AND experience_years >= 5;
