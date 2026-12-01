CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);
INSERT INTO customers VALUES
(201, 'Arun'), (202, 'Priya'), (203, 'Meena'), (204, 'Ravi');
INSERT INTO orders VALUES
(1001, 201, 2500.00), (1002, 201, 3500.00),
(1003, 202, 4200.00), (1004, 203, 1800.00);
