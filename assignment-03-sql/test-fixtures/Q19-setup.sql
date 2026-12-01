CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    membership VARCHAR(20)
);

INSERT INTO customers VALUES
(401, 'Arun Kumar', 'Chennai', 'Gold'),
(402, 'Priya', 'Coimbatore', 'Silver'),
(403, 'Anitha', 'Madurai', 'Gold'),
(404, 'Ravi', 'Salem', 'Bronze'),
(405, 'Ajay', 'Chennai', 'Silver');
