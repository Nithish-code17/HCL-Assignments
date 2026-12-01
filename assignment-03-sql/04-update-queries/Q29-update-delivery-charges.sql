-- Q29: Update Delivery Charges
UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000.00 AND 5000.00;
