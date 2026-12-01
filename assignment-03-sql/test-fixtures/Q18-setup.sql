CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(301, 'Keyboard', 'Accessories', 1200.00),
(302, 'Monitor', 'Electronics', 8500.00),
(303, 'Mouse', 'Accessories', 900.00),
(304, 'Headphones', 'Electronics', 3500.00),
(305, 'Webcam', 'Electronics', 4500.00);
