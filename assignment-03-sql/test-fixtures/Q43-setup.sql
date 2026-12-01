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
(801, 'Arun'), (802, 'Priya'), (803, 'Meena'), (804, 'Ravi');
INSERT INTO orders VALUES
(8011, 801, 2500.00), (8012, 801, 3500.00),
(8013, 802, 4200.00), (8014, 803, 1800.00);
