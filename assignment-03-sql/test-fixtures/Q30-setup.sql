CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    membership VARCHAR(20),
    total_spent DECIMAL(12,2),
    discount DECIMAL(5,2)
);

INSERT INTO customers VALUES
(5001, 'Ravi Kumar', 'Chennai', 'Regular', 92000.00, 5.00),
(5002, 'Anitha Devi', 'Coimbatore', 'Regular', 48000.00, 5.00),
(5003, 'Suresh Raj', 'Madurai', 'Regular', 76000.00, 5.00),
(5004, 'Priya Sharma', 'Salem', 'Regular', 68000.00, 5.00),
(5005, 'Kavin Kumar', 'Trichy', 'Regular', 125000.00, 5.00),
(5006, 'Meena Raj', 'Erode', 'Regular', 75000.00, 5.00);
