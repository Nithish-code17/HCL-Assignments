-- Q33: Update Flight Status
UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
  AND status = 'Scheduled';
