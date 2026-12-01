CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(501, 'Suresh', 'IT', 65000.00),
(502, 'Divya', 'HR', 70000.00),
(503, 'Ganesh', 'Finance', 78000.00),
(504, 'Priya', 'Sales', 55000.00),
(505, 'Manoj', 'IT', 48000.00),
(506, 'Lakshmi', 'Finance', 52000.00);
