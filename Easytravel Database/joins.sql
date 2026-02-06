-- Join customers and bookings using customer_id
SELECT 
    bookings.booking_id,
    bookings.customer_id,
    bookings.total_amount,
    bookings.booking_date
FROM bookings
JOIN customers 
ON bookings.customer_id = customers.customer_id;