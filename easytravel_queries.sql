-- This file runs fun queries. Run after data!

-- Simple SELECT: Show all bookings
SELECT * FROM Bookings;

-- JOIN: Show bookings with customer names and flight info
SELECT b.booking_id, c.preferences, f.airline, a.name AS hotel_name
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
JOIN Flights f ON b.flight_id = f.flight_id
JOIN Accommodations a ON b.accom_id = a.accom_id;

-- LEFT JOIN: All flights, even if not booked
SELECT f.flight_id, b.booking_id
FROM Flights f
LEFT JOIN Bookings b ON f.flight_id = b.flight_id;

-- CASE: Make status more readable
SELECT booking_id, total_price,
       CASE WHEN status = 'Confirmed' THEN 'Ready to Go!' ELSE 'Not Ready' END AS status_desc
FROM Bookings;

-- Aggregates: Average rating from feedback
SELECT AVG(rating) AS avg_rating FROM Feedback;

-- MIN/MAX: Cheapest and most expensive booking
SELECT MIN(total_price) AS min_price, MAX(total_price) AS max_price FROM Bookings;

-- TCL: Transaction for a new booking (uses BEGIN/COMMIT for safety)
BEGIN;
INSERT INTO Bookings (customer_id, flight_id, accom_id, total_price) VALUES (1, 1, 1, 400.00);
INSERT INTO Payments (booking_id, method, amount) VALUES (31, 'Credit', 400.00);
COMMIT;

-- Access Demo: As admin (this just shows all bookings; in real demo, log in as role in psql)
SELECT * FROM Bookings;