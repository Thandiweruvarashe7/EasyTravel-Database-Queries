-- Categorise bookings based on total amount
SELECT 
    booking_id,
    total_amount,
    CASE
        WHEN total_amount >= 1000 THEN 'High'
        ELSE 'Normal'
    END AS booking_category
FROM bookings;