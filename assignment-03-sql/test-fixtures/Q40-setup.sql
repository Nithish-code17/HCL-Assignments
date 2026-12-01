CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    amount DECIMAL(10,2)
);
INSERT INTO sales VALUES
(501, 'Laptop', 50000.00), (502, 'Mouse', 1200.00),
(503, 'Laptop', 55000.00), (504, 'Keyboard', 2500.00),
(505, 'Mouse', 1500.00);
