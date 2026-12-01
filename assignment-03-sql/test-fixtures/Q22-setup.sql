CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    order_year INT,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(701, 'Arun', 2025, 4500.00),
(702, 'Priya', 2024, 6000.00),
(703, 'Karthik', 2025, 12000.00),
(704, 'Meena', 2025, 8500.00),
(705, 'Rahul', 2025, 1500.00),
(706, 'Divya', 2025, 3000.00);
