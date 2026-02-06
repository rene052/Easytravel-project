-- Data: Add Rows to Tables (30+ per major table)
INSERT INTO Users (username, password, role) VALUES
('admin1', 'pass', 'Admin'), ('admin2', 'pass', 'Admin'), ('admin3', 'pass', 'Admin'), ('admin4', 'pass', 'Admin'), ('admin5', 'pass', 'Admin'),
('admin6', 'pass', 'Admin'), ('admin7', 'pass', 'Admin'), ('admin8', 'pass', 'Admin'), ('admin9', 'pass', 'Admin'), ('admin10', 'pass', 'Admin'),
('agent1', 'pass', 'TravelAgent'), ('agent2', 'pass', 'TravelAgent'), ('agent3', 'pass', 'TravelAgent'), ('agent4', 'pass', 'TravelAgent'), ('agent5', 'pass', 'TravelAgent'),
('agent6', 'pass', 'TravelAgent'), ('agent7', 'pass', 'TravelAgent'), ('agent8', 'pass', 'TravelAgent'), ('agent9', 'pass', 'TravelAgent'), ('agent10', 'pass', 'TravelAgent'),
('cust1', 'pass', 'Customer'), ('cust2', 'pass', 'Customer'), ('cust3', 'pass', 'Customer'), ('cust4', 'pass', 'Customer'), ('cust5', 'pass', 'Customer'),
('cust6', 'pass', 'Customer'), ('cust7', 'pass', 'Customer'), ('cust8', 'pass', 'Customer'), ('cust9', 'pass', 'Customer'), ('cust10', 'pass', 'Customer');

INSERT INTO Customers (user_id, loyalty_points, preferences) VALUES
(21, 100, 'Beach'), (22, 200, 'City'), (23, 150, 'Mountains'), (24, 50, 'Lakes'), (25, 300, 'Beach'),
(26, 120, 'City'), (27, 180, 'Mountains'), (28, 90, 'Lakes'), (29, 250, 'Beach'), (30, 400, 'City'),
(21, 110, 'Beach'), (22, 210, 'City'), (23, 160, 'Mountains'), (24, 60, 'Lakes'), (25, 310, 'Beach'),
(26, 130, 'City'), (27, 190, 'Mountains'), (28, 100, 'Lakes'), (29, 260, 'Beach'), (30, 410, 'City'),
(21, 120, 'Beach'), (22, 220, 'City'), (23, 170, 'Mountains'), (24, 70, 'Lakes'), (25, 320, 'Beach'),
(26, 140, 'City'), (27, 200, 'Mountains'), (28, 110, 'Lakes'), (29, 270, 'Beach'), (30, 420, 'City');

INSERT INTO Flights (airline, route, capacity, class) VALUES
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First'),
('Delta', 'NYC-LAX', 200, 'Economy'), ('United', 'LAX-JFK', 150, 'Business'), ('American', 'MIA-ORD', 180, 'First');

INSERT INTO Accommodations (name, type, price, amenities) VALUES
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa'),
('Hotel A', 'Hotel', 150.00, 'Pool'), ('Villa B', 'Vacation Home', 300.00, 'Kitchen'), ('Resort C', 'Hotel', 200.00, 'Spa');

INSERT INTO Bookings (customer_id, flight_id, accom_id, total_price, status) VALUES
(1, 1, 1, 500.00, 'Confirmed'), (2, 2, 2, 600.00, 'Pending'), (3, 3, 3, 700.00, 'Canceled'),
(4, 4, 4, 500.00, 'Confirmed'), (5, 5, 5, 600.00, 'Pending'), (6, 6, 6, 700.00, 'Canceled'),
(7, 7, 7, 500.00, 'Confirmed'), (8, 8, 8, 600.00, 'Pending'), (9, 9, 9, 700.00, 'Canceled'),
(10, 10, 10, 500.00, 'Confirmed'), (11, 11, 11, 600.00, 'Pending'), (12, 12, 12, 700.00, 'Canceled'),
(13, 13, 13, 500.00, 'Confirmed'), (14, 14, 14, 600.00, 'Pending'), (15, 15, 15, 700.00, 'Canceled'),
(16, 16, 16, 500.00, 'Confirmed'), (17, 17, 17, 600.00, 'Pending'), (18, 18, 18, 700.00, 'Canceled'),
(19, 19, 19, 500.00, 'Confirmed'), (20, 20, 20, 600.00, 'Pending'), (21, 21, 21, 700.00, 'Canceled'),
(22, 22, 22, 500.00, 'Confirmed'), (23, 23, 23, 600.00, 'Pending'), (24, 24, 24, 700.00, 'Canceled'),
(25, 25, 25, 500.00, 'Confirmed'), (26, 26, 26, 600.00, 'Pending'), (27, 27, 27, 700.00, 'Canceled'),
(28, 28, 28, 500.00, 'Confirmed'), (29, 29, 29, 600.00, 'Pending'), (30, 30, 30, 700.00, 'Canceled');

INSERT INTO Payments (booking_id, method, amount) VALUES
(1, 'Credit', 500.00), (2, 'Bank', 600.00), (3, 'Loyalty', 700.00),
(4, 'Credit', 500.00), (5, 'Bank', 600.00), (6, 'Loyalty', 700.00),
(7, 'Credit', 500.00), (8, 'Bank', 600.00), (9, 'Loyalty', 700.00),
(10, 'Credit', 500.00), (11, 'Bank', 600.00), (12, 'Loyalty', 700.00),
(13, 'Credit', 500.00), (14, 'Bank', 600.00), (15, 'Loyalty', 700.00),
(16, 'Credit', 500.00), (17, 'Bank', 600.00), (18, 'Loyalty', 700.00),
(19, 'Credit', 500.00), (20, 'Bank', 600.00), (21, 'Loyalty', 700.00),
(22, 'Credit', 500.00), (23, 'Bank', 600.00), (24, 'Loyalty', 700.00),
(25, 'Credit', 500.00), (26, 'Bank', 600.00), (27, 'Loyalty', 700.00),
(28, 'Credit', 500.00), (29, 'Bank', 600.00), (30, 'Loyalty', 700.00);

INSERT INTO Feedback (booking_id, rating, comments) VALUES
(1, 5, 'Amazing trip!'), (2, 4, 'Good but long flight'), (3, 3, 'Okay, but hotel was noisy'),
(4, 5, 'Loved the beach'), (5, 4, 'City was fun'), (6, 2, 'Mountains were cold'),
(7, 5, 'Perfect vacation'), (8, 4, 'Flight was smooth'), (9, 3, 'Hotel needs cleaning'),
(10, 5, 'Best ever'), (11, 4, 'Lakes were beautiful'), (12, 1, 'Terrible service'),
(13, 5, 'Will book again'), (14, 4, 'Good value'), (15, 3, 'Flight delayed'),
(16, 5, 'Family loved it'), (17, 4, 'Nice hotel'), (18, 2, 'Too expensive'),
(19, 5, 'Relaxing getaway'), (20, 4, 'City break was great'), (21, 3, 'Mountains too steep'),
(22, 5, 'Excellent'), (23, 4, 'Smooth booking'), (24, 2, 'Poor amenities'),
(25, 5, 'Highly recommend'), (26, 4, 'Fun adventure'), (27, 3, 'Flight was bumpy'),
(28, 5, 'Memorable'), (29, 4, 'Good food'), (30, 1, 'Canceled last minute');

INSERT INTO Promotions (name, discount_percent, exclusive_to_loyalty) VALUES
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE),
('Summer Sale', 10.00, FALSE), ('Loyalty Bonus', 15.00, TRUE), ('Winter Deal', 20.00, FALSE);

INSERT INTO BookingServices (booking_id, service_id) VALUES
(1, 1), (2, 2), (3, 1), (4, 2), (5, 1), (6, 2), (7, 1), (8, 2), (9, 1), (10, 2),
(11, 1), (12, 2), (13, 1), (14, 2), (15, 1), (16, 2), (17, 1), (18, 2), (19, 1), (20, 2),
(21, 1), (22, 2), (23, 1), (24, 2), (25, 1), (26, 2), (27, 1), (28, 2), (29, 1), (30, 2);