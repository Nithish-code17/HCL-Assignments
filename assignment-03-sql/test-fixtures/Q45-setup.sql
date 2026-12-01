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
(1001, 'Arun'), (1002, 'Priya'), (1003, 'Meena'), (1004, 'Ravi');
INSERT INTO orders VALUES
(10001, 1001, 3000.00), (10002, 1002, 4000.00),
(10003, 1005, 2500.00), (10004, 1002, 1500.00);
