-- Q23: Find Customers by City and Name Pattern
SELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
  AND customer_name LIKE '%a'
ORDER BY customer_id;
