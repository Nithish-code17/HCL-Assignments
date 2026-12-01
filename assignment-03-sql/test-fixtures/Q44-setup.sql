CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    employee_id INT,
    amount DECIMAL(10,2)
);
INSERT INTO employees VALUES
(901, 'Arun', 1), (902, 'Priya', 1), (903, 'Ravi', 2),
(904, 'Meena', 2), (905, 'Karthik', 3);
INSERT INTO departments VALUES (1, 'IT'), (2, 'Sales'), (3, 'Finance');
INSERT INTO sales VALUES
(9001, 901, 30000.00), (9002, 902, 28000.00), (9003, 903, 20000.00),
(9004, 904, 25000.00), (9005, 905, 60000.00);
