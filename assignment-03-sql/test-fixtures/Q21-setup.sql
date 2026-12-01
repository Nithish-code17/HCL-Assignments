CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(601, 'Laptop Pro 14', 'Laptop', 75000.00),
(602, 'Mobile X1', 'Mobile', 28000.00),
(603, 'Mobile Pro Max', 'Mobile', 65000.00),
(604, 'Laptop Basic', 'Laptop', 45000.00),
(605, 'Tablet Pro', 'Tablet', 32000.00),
(606, 'Mobile Lite', 'Mobile', 18000.00);
