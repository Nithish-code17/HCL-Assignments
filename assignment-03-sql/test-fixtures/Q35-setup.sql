CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    stock_quantity INT,
    status VARCHAR(20),
    price DECIMAL(10,2)
);

INSERT INTO inventory VALUES
(10001, 'Bluetooth Speaker', 'Electronics', 6, 'Low Stock', 3200.00),
(10002, 'Office Chair', 'Furniture', 5, 'Low Stock', 6500.00),
(10003, 'Wireless Earbuds', 'Electronics', 8, 'Low Stock', 2800.00),
(10004, 'Laptop Bag', 'Accessories', 15, 'In Stock', 1800.00),
(10005, 'USB Hub', 'Accessories', 4, 'Low Stock', 1200.00),
(10006, 'Study Table', 'Furniture', 7, 'Low Stock', 7500.00),
(10007, 'Smart Watch', 'Electronics', 9, 'Low Stock', 5500.00);
