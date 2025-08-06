CREATE TABLE room_types (room_type_id INT PRIMARY KEY, type_name VARCHAR(100));
CREATE TABLE guests (guest_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE rooms (room_id INT PRIMARY KEY, room_type_id INT,
    FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id));
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
CREATE INDEX idx_room_type ON rooms(room_type_id);
CREATE INDEX idx_check_in ON bookings(check_in);
CREATE INDEX idx_guest_id ON bookings(guest_id);
EXPLAIN SELECT * FROM bookings JOIN guests USING(guest_id) WHERE check_in >= '2025-01-01';
SELECT g.name, SUM(p.amount) AS total_spent
FROM guests g JOIN bookings b ON g.guest_id = b.guest_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY g.guest_id ORDER BY total_spent DESC LIMIT 10;
CREATE TABLE daily_revenue_summary AS
SELECT check_in AS date, SUM(amount) AS total_revenue
FROM bookings b JOIN payments p ON b.booking_id = p.booking_id
GROUP BY check_in;
