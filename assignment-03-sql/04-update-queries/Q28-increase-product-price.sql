-- Q28: Increase Product Price
UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';
