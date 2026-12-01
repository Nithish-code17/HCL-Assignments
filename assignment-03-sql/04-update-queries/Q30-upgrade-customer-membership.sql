-- Q30: Upgrade Customer Membership
UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;
