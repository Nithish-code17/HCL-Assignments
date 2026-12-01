-- Q19: Find Customers by Name Pattern
SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%'
ORDER BY customer_id;
