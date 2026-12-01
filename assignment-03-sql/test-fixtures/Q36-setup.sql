CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT
);
INSERT INTO departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales');
INSERT INTO employees VALUES
(101, 'Arun', 1), (102, 'Priya', 2), (103, 'Karthik', 1),
(104, 'Meena', 3), (105, 'Ravi', 2);
