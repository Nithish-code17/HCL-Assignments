CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees VALUES
(601, 'Arun', 'IT', 70000.00), (602, 'Priya', 'IT', 80000.00),
(603, 'Ravi', 'HR', 50000.00), (604, 'Meena', 'HR', 55000.00),
(605, 'Karthik', 'Finance', 75000.00), (606, 'Divya', 'Finance', 65000.00);
