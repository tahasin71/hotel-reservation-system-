-- Create the hotel database and start using it
CREATE DATABASE IF NOT EXISTS hotel_reservation;
USE hotel_reservation;

CREATE TABLE IF NOT EXISTS Guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    country VARCHAR(50)
);

INSERT IGNORE INTO Guests
(first_name, last_name, email, phone, country)
VALUES
('Abir', 'Sha', 'abir@goolge.com', '000000001', 'Germany'),
('Sarah', 'Ramznani', 'sarah@gisma.com', '000000002', 'France'),
('Daud', 'Ibrahim', 'david@yeahoo.com', '000000003', 'United Kingdom');



CREATE TABLE IF NOT EXISTS Room_Types (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
);

INSERT IGNORE INTO Room_Types (type_name, description)
VALUES
('Single', 'Room for one guest'),
('Double', 'Room for two guests'),
('Suite', 'Luxury room with extra facilities');


CREATE TABLE IF NOT EXISTS Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type_id INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    room_status VARCHAR(20) DEFAULT 'Available',

    FOREIGN KEY (room_type_id)
        REFERENCES Room_Types(room_type_id),

    CHECK (price_per_night >= 0)
);

INSERT IGNORE INTO Rooms
(room_number, room_type_id, price_per_night, room_status)
VALUES
('101',
 (SELECT room_type_id FROM Room_Types WHERE type_name = 'Single'),
 50.00, 'Available'),

('102',
 (SELECT room_type_id FROM Room_Types WHERE type_name = 'Single'),
 55.00, 'Available'),

('201',
 (SELECT room_type_id FROM Room_Types WHERE type_name = 'Double'),
 80.00, 'Available'),

('202',
 (SELECT room_type_id FROM Room_Types WHERE type_name = 'Double'),
 85.00, 'Available'),

('301',
 (SELECT room_type_id FROM Room_Types WHERE type_name = 'Suite'),
 150.00, 'Available');

CREATE TABLE IF NOT EXISTS Reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    booking_date DATE NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    reservation_status VARCHAR(20) NOT NULL DEFAULT 'Confirmed',

    FOREIGN KEY (guest_id)
        REFERENCES Guests(guest_id),

    FOREIGN KEY (room_id)
        REFERENCES Rooms(room_id),

    CHECK (check_out > check_in),

    CHECK (reservation_status IN
        ('Confirmed', 'Cancelled', 'Completed'))
);



INSERT INTO Reservations
(guest_id, room_id, booking_date, check_in,
 check_out, reservation_status)

SELECT
    g.guest_id,
    rm.room_id,
    '2026-12-07',
    '2026-12-11',
    '2026-12-14',
    'Confirmed'

FROM Guests g
CROSS JOIN Rooms rm

WHERE g.email = 'abir@goolge.com'
AND rm.room_number = '101'
AND NOT EXISTS (
    SELECT 1
    FROM Reservations r
    WHERE r.room_id = rm.room_id
    AND r.reservation_status <> 'Cancelled'
    AND r.check_in < '2026-12-14'
    AND r.check_out > '2026-12-11'
);



SHOW TABLES;

SELECT * FROM Guests;
SELECT * FROM Room_Types;
SELECT * FROM Rooms;
SELECT * FROM Reservations;


SELECT
    rm.room_number,
    rt.type_name,
    rm.price_per_night,
    rm.room_status

FROM Rooms rm
INNER JOIN Room_Types rt
    ON rm.room_type_id = rt.room_type_id;



SELECT
    r.reservation_id,
    g.first_name,
    g.last_name,
    rm.room_number,
    r.check_in,
    r.check_out,
    r.reservation_status

FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id;



SELECT
    r.reservation_id,
    g.first_name,
    g.last_name,
    rm.room_number,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS total_nights,
    rm.price_per_night,
    DATEDIFF(r.check_out, r.check_in)
        * rm.price_per_night AS total_cost,
    r.reservation_status

FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id;


CREATE TABLE IF NOT EXISTS Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Pending',

    FOREIGN KEY (reservation_id)
        REFERENCES Reservations(reservation_id),

    CHECK (amount > 0),

    CHECK (payment_method IN
        ('Cash', 'Credit Card', 'Debit Card', 'Bank Transfer')),

    CHECK (payment_status IN
        ('Pending', 'Completed', 'Failed'))
);



INSERT INTO Payments
(reservation_id, payment_date, amount,
 payment_method, payment_status)

SELECT
    r.reservation_id,
    '2026-12-07',
    150.00,
    'Credit Card',
    'Completed'

FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id

WHERE g.email = 'abir@goolge.com'
AND rm.room_number = '101'
AND r.check_in = '2026-12-11'
AND r.check_out = '2026-12-14'
AND r.reservation_status = 'Confirmed'
AND NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.reservation_id = r.reservation_id
    AND p.payment_date = '2026-12-07'
    AND p.amount = 150.00
    AND p.payment_method = 'Credit Card'
);

SELECT * FROM Payments;



SELECT COALESCE(SUM(amount), 0) AS total_revenue
FROM Payments
WHERE payment_status = 'Completed';




INSERT INTO Guests
(first_name, last_name, email, phone, country)
VALUES
('MUSSA', 'SHAIKH', 'musa@example.com',
 '000000004', 'Germany');


SELECT * FROM Guests;




SELECT * FROM Guests
WHERE country = 'Germany';



SELECT * FROM Guests
WHERE first_name LIKE 'M%';


UPDATE Guests
SET country = 'France'
WHERE email = 'musa@example.com';



DELETE FROM Guests
WHERE email = 'musa@example.com';

SELECT * FROM Guests;



SELECT COUNT(*) AS total_guests
FROM Guests;



SELECT AVG(price_per_night) AS average_price
FROM Rooms;



SELECT MIN(price_per_night) AS cheapest_room
FROM Rooms;


SELECT MAX(price_per_night) AS expensive_room
FROM Rooms;



SELECT country, COUNT(*) AS total_guests
FROM Guests
GROUP BY country;



SELECT
    rt.type_name,
    COUNT(r.room_id) AS total_rooms

FROM Room_Types rt
LEFT JOIN Rooms r
    ON rt.room_type_id = r.room_type_id

GROUP BY rt.room_type_id, rt.type_name;



SELECT
    rt.type_name,
    COUNT(r.room_id) AS total_rooms

FROM Room_Types rt
INNER JOIN Rooms r
    ON rt.room_type_id = r.room_type_id

GROUP BY rt.room_type_id, rt.type_name
HAVING COUNT(r.room_id) > 1;



SELECT 'Guests' AS table_name, COUNT(*) AS total_records
FROM Guests

UNION ALL

SELECT 'Room_Types', COUNT(*) FROM Room_Types

UNION ALL

SELECT 'Rooms', COUNT(*) FROM Rooms

UNION ALL

SELECT 'Reservations', COUNT(*) FROM Reservations

UNION ALL

SELECT 'Payments', COUNT(*) FROM Payments;


SELECT
    r.reservation_id,
    CONCAT(g.first_name, ' ', g.last_name) AS guest_name,
    rm.room_number,
    r.check_in,
    r.check_out,
    r.reservation_status

FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id;



SELECT
    payment_id,
    reservation_id,
    amount,
    payment_method,
    payment_status
FROM Payments;



SELECT
    r1.reservation_id AS booking_1,
    r2.reservation_id AS booking_2,
    r1.room_id

FROM Reservations r1
INNER JOIN Reservations r2
    ON r1.room_id = r2.room_id
    AND r1.reservation_id < r2.reservation_id

WHERE r1.check_in < r2.check_out
AND r1.check_out > r2.check_in
AND r1.reservation_status = 'Confirmed'
AND r2.reservation_status = 'Confirmed';



SELECT
    reservation_id,
    payment_date,
    amount,
    payment_method,
    COUNT(*) AS payment_count

FROM Payments

GROUP BY
    reservation_id,
    payment_date,
    amount,
    payment_method

HAVING COUNT(*) > 1;



SELECT
    COUNT(*) AS total_payments,
    COALESCE(SUM(amount), 0) AS total_revenue

FROM Payments
WHERE payment_status = 'Completed';



CREATE INDEX idx_room_booking_dates
ON Reservations (room_id, check_in, check_out);

SHOW INDEX FROM Reservations;
SHOW INDEX FROM Rooms;
SHOW INDEX FROM Payments;



CREATE OR REPLACE VIEW reservation_details AS

SELECT
    r.reservation_id,
    g.first_name,
    g.last_name,
    rm.room_number,
    r.check_in,
    r.check_out,
    DATEDIFF(r.check_out, r.check_in) AS total_nights,
    rm.price_per_night,
    DATEDIFF(r.check_out, r.check_in)
        * rm.price_per_night AS total_cost,
    r.reservation_status

FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id;



SELECT * FROM reservation_details;



SELECT
    reservation_id,
    room_number,
    total_nights,
    price_per_night,
    total_cost

FROM reservation_details;


SELECT r.*
FROM Reservations r
INNER JOIN Rooms rm
    ON r.room_id = rm.room_id
WHERE rm.room_number = '101'
AND r.reservation_status = 'Confirmed'
AND r.check_in < '2026-12-16'
AND r.check_out > '2026-12-13';


SELECT
    rm.room_id,
    rm.room_number,
    rt.type_name,
    rm.price_per_night
FROM Rooms rm
INNER JOIN Room_Types rt
    ON rm.room_type_id = rt.room_type_id
WHERE rm.room_status = 'Available'
AND NOT EXISTS (
    SELECT 1
    FROM Reservations r
    WHERE r.room_id = rm.room_id
    AND r.reservation_status = 'Confirmed'
    AND r.check_in < '2026-12-16'
    AND r.check_out > '2026-12-13'
);
use hotel_reservation;

SHOW FULL TABLES;

SELECT 'Guests' AS table_name, COUNT(*) AS total_records
FROM Guests
UNION ALL
SELECT 'Room_Types', COUNT(*) FROM Room_Types
UNION ALL
SELECT 'Rooms', COUNT(*) FROM Rooms
UNION ALL
SELECT 'Reservations', COUNT(*) FROM Reservations
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments;

select * from reservation_details;

SELECT
    COUNT(*) AS total_payments,
    COALESCE(SUM(amount), 0) AS total_revenue
FROM Payments
WHERE payment_status = 'Completed';



SELECT
    rm.room_number,
    rt.type_name,
    rm.price_per_night
FROM Rooms rm
INNER JOIN Room_Types rt
    ON rm.room_type_id = rt.room_type_id
WHERE rm.room_status = 'Available'
AND NOT EXISTS (
    SELECT 1
    FROM Reservations r
    WHERE r.room_id = rm.room_id
    AND r.reservation_status = 'Confirmed'
    AND r.check_in < '2026-12-16'
    AND r.check_out > '2026-12-13'
);

INSERT INTO Guests
(first_name, last_name, email, phone, country)
VALUES
('Test', 'Guest', 'test@example.com',
'0000000000', 'Germany');

SELECT *
FROM Guests
WHERE email = 'test@example.com';

UPDATE Guests
SET country = 'France'
WHERE email = 'test@example.com';

SELECT *
FROM Guests
WHERE email = 'test@example.com';


DELETE FROM Guests
WHERE email = 'test@example.com';

INSERT INTO Rooms
(room_number, room_type_id, price_per_night, room_status)
VALUES
('101', 1, 50.00, 'Available');

INSERT INTO Rooms
(room_number, room_type_id, price_per_night, room_status)
VALUES
('999', 1, -50.00, 'Available');



INSERT INTO Guests
(first_name, last_name, email, country)
VALUES
(NULL, 'Test', 'nulltest@example.com', 'Germany');

INSERT INTO Reservations
(guest_id, room_id, booking_date,
check_in, check_out, reservation_status)
VALUES
(999999, 1, '2026-12-09',
'2027-01-10', '2027-01-12', 'Confirmed');

SELECT *
FROM Reservations
WHERE room_id = 1
AND reservation_status = 'Confirmed'
AND check_in < '2026-12-16'
AND check_out > '2026-12-13';

SHOW TRIGGERS FROM hotel_reservation;

SELECT * FROM Reservations;

SELECT COUNT(*) AS booking_conflicts
FROM Reservations
WHERE room_id = 1
AND reservation_status = 'Confirmed'
AND check_in < '2026-12-16'
AND check_out > '2026-12-13';

SELECT COUNT(*) AS booking_conflicts
FROM Reservations
WHERE room_id = 1
AND reservation_status = 'Confirmed'
AND check_in < '2026-12-18'
AND check_out > '2026-12-14';

SELECT *
FROM Reservations
WHERE check_out <= check_in;

SHOW CREATE TABLE Reservations;

SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'hotel_reservation'
AND TABLE_NAME = 'reservations';

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'hotel_reservation'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT
    reservation_id,
    guest_id,
    room_id,
    check_in,
    check_out,
    reservation_status
FROM Reservations;

SELECT r.reservation_id
FROM Reservations r
LEFT JOIN Guests g
    ON r.guest_id = g.guest_id
LEFT JOIN Rooms rm
    ON r.room_id = rm.room_id
WHERE g.guest_id IS NULL
   OR rm.room_id IS NULL;

SELECT * FROM reservation_details;

SELECT guest_id, first_name, last_name
FROM Guests;

SELECT
    r.reservation_id,
    g.guest_id,
    g.first_name,
    g.last_name,
    r.room_id,
    r.check_in,
    r.check_out
FROM Reservations r
INNER JOIN Guests g
    ON r.guest_id = g.guest_id;

SELECT * FROM reservation_details;

SELECT
    COUNT(*) AS total_payments,
    COALESCE(SUM(amount), 0) AS total_revenue
FROM Payments
WHERE payment_status = 'Completed';

USE hotel_reservation;

SELECT DATABASE();

SHOW FULL TABLES;

SELECT 'guests' AS table_name, COUNT(*) AS total_records FROM guests
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'reservations', COUNT(*) FROM reservations
UNION ALL
SELECT 'room_types', COUNT(*) FROM room_types
UNION ALL
SELECT 'rooms', COUNT(*) FROM rooms;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'hotel_reservation'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT r.reservation_id
FROM reservations r
LEFT JOIN guests g
    ON r.guest_id = g.guest_id
LEFT JOIN rooms rm
    ON r.room_id = rm.room_id
WHERE g.guest_id IS NULL
   OR rm.room_id IS NULL;

SELECT *
FROM reservations
WHERE check_out <= check_in
   OR check_in IS NULL
   OR check_out IS NULL;

SELECT * FROM reservation_details;

SELECT
    COUNT(*) AS total_payments,
    COALESCE(SUM(amount), 0) AS total_revenue
FROM payments
WHERE payment_status = 'Completed';
