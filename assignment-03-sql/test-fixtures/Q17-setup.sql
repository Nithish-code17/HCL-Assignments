CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(201, 'Anitha', 'IT', 55000.00),
(202, 'Bala', 'HR', 45000.00),
(203, 'Deepak', 'Finance', 60000.00),
(204, 'Kavya', 'Sales', 48000.00),
(205, 'Naveen', 'IT', 52000.00);
