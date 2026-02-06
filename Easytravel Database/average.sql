-- Calculate booking statistics
SELECT 
    AVG(total_amount) AS average_booking,
    MAX(total_amount) AS highest_booking,
    MIN(total_amount) AS lowest_booking
FROM bookings;