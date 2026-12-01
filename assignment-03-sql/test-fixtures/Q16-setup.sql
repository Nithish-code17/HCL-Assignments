CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    status VARCHAR(20)
);

INSERT INTO employees VALUES
(101, 'Arun', 'IT', 'Active'),
(102, 'Priya', 'HR', 'Inactive'),
(103, 'Karthik', 'Finance', 'Active'),
(104, 'Meena', 'IT', 'Active'),
(105, 'Rahul', 'Sales', 'Inactive');
