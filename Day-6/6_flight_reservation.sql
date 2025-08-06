CREATE TABLE airlines (airline_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE airports (airport_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    airline_id INT,
    departure_airport INT,
    arrival_airport INT,
    flight_date DATE,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id),
    FOREIGN KEY (departure_airport) REFERENCES airports(airport_id),
    FOREIGN KEY (arrival_airport) REFERENCES airports(airport_id)
);
CREATE TABLE passengers (passenger_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);
CREATE INDEX idx_flight_date ON flights(flight_date);
CREATE INDEX idx_departure_airport ON flights(departure_airport);
CREATE INDEX idx_passenger_id ON bookings(passenger_id);
EXPLAIN SELECT * FROM flights WHERE flight_date >= CURDATE() AND departure_airport = 1;
SELECT passenger_id, COUNT(*) AS flight_count FROM bookings GROUP BY passenger_id ORDER BY flight_count DESC;
CREATE TABLE frequent_flyer_summary AS
SELECT passenger_id, COUNT(*) AS flights FROM bookings GROUP BY passenger_id;
SELECT * FROM flights WHERE flight_date >= CURDATE() ORDER BY flight_date ASC LIMIT 5;
