-- Q31: Update Library Book Availability
UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');
