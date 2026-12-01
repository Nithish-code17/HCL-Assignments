CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO products VALUES
(3001, 'Aspire 5', 'Laptop', 55000.00, 12),
(3002, 'Galaxy Tab', 'Tablet', 28000.00, 20),
(3003, 'IdeaPad Slim', 'Laptop', 62000.00, 10),
(3004, 'Wireless Mouse', 'Accessories', 900.00, 45),
(3005, 'VivoBook 15', 'Laptop', 58000.00, 15),
(3006, 'USB Keyboard', 'Accessories', 1200.00, 30);
