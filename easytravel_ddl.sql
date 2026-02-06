-- DDL: Create Tables and Rules
CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('Admin', 'TravelAgent', 'Customer'))
);

CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES Users(user_id) ON DELETE CASCADE,
    loyalty_points INTEGER DEFAULT 0,
    preferences TEXT
);

CREATE TABLE Flights (
    flight_id SERIAL PRIMARY KEY,
    airline VARCHAR(100),
    route VARCHAR(200),
    capacity INTEGER,
    class VARCHAR(20) CHECK (class IN ('Economy', 'Business', 'First'))
);

CREATE TABLE Accommodations (
    accom_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    type VARCHAR(50),
    price DECIMAL(10,2),
    amenities TEXT
);

CREATE TABLE Bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES Customers(customer_id),
    flight_id INTEGER REFERENCES Flights(flight_id),
    accom_id INTEGER REFERENCES Accommodations(accom_id),
    total_price DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'Pending' CHECK (status IN ('Pending', 'Confirmed', 'Canceled'))
);

CREATE TABLE Payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INTEGER REFERENCES Bookings(booking_id),
    method VARCHAR(20) CHECK (method IN ('Credit', 'Bank', 'Loyalty')),
    amount DECIMAL(10,2)
);

CREATE TABLE Feedback (
    feedback_id SERIAL PRIMARY KEY,
    booking_id INTEGER REFERENCES Bookings(booking_id),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    comments TEXT
);

CREATE TABLE Promotions (
    promo_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    discount_percent DECIMAL(5,2),
    exclusive_to_loyalty BOOLEAN DEFAULT FALSE
);

CREATE TABLE BookingServices (
    booking_id INTEGER REFERENCES Bookings(booking_id),
    service_id INTEGER,
    PRIMARY KEY (booking_id, service_id)
);

-- DCL: Create Roles (Drop first if they exist)
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS travelagent_role;
DROP ROLE IF EXISTS customer_role;

CREATE ROLE admin_role LOGIN PASSWORD 'adminpass';
CREATE ROLE travelagent_role LOGIN PASSWORD 'agentpass';
CREATE ROLE customer_role LOGIN PASSWORD 'custpass';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT SELECT, INSERT, UPDATE ON bookings TO travelagent_role;
GRANT SELECT ON customers TO travelagent_role;
GRANT SELECT, UPDATE ON payments TO customer_role;
GRANT SELECT ON feedback TO customer_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;