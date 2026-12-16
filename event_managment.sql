CREATE DATABASE smart_event_management;

USE smart_event_management;

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(98),
    location VARCHAR(99),
    capacity INT NOT NULL
);

CREATE TABLE Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(96),
    contact_email VARCHAR(99),
    phone_number VARCHAR(15)
);

CREATE TABLE Attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15)
);


CREATE TABLE Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10,2),
    total_seats INT,
    available_seats INT,

FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE NOT NULL,
    status VARCHAR(20),

FOREIGN KEY (event_id) REFERENCES Events(event_id),
FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id),

UNIQUE (event_id, attendee_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status VARCHAR(20) NOT NULL,
    payment_date DATETIME ,

FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);



INSERT INTO Venues 
VALUES(1, 'City Hall', 'Jamnagar', 510),
(2, 'Royal Garden', 'Rajkot', 820),
(3, 'Green Palace', 'Ahmedabad', 1000),
(4, 'Community Ground', 'Jamnagar', 300);


INSERT INTO Organizers 
VALUES(1, 'Amit Shah', 'amit@gmail.com', '9876500001'),
(2, 'Neha Patel', 'neha@gmail.com', '9876500002'),
(3, 'Rahul Mehta', NULL, '9876500003'),
(4, 'Priya Desai', 'priya@gmail.com', '9876500004');


INSERT INTO Attendees 
VALUES(1, 'Ravi Kumar', 'ravi@gmail.com', '9000000001'),
(2, 'Meena Patel', 'meena@gmail.com', '9000000002'),
(3, 'Karan Shah', 'karan@gmail.com', '9000000003'),
(4, 'Pooja Joshi', NULL, '9000000004'),
(5, 'Arjun Mehta', 'arjun@gmail.com', '9000000005'),
(6, 'Nisha Dave', 'nisha@gmail.com', '9000000006'),
(7, 'Jay Patel', 'jay@gmail.com', '9000000007');


INSERT INTO Events 
VALUES(1, 'Music Night', '2026-12-20', 1, 1, 500, 500, 80),
(2, 'Food Festival', '2026-12-22', 2, 2, 300, 800, 400),
(3, 'Tech Conference', '2026-12-25', 3, 3, 1000, 1000, 150),
(4, 'Dance Show', '2026-12-28', 4, 4, 250, 300, 250),
(5, 'Business Meet', '2027-01-10', 1, 1, 700, 500, 500),
(6, 'Art Exhibition', '2026-12-30', 2, 2, 200, 800, 800);

INSERT INTO Tickets 
VALUES(1, 1, 1, '2026-12-12', 'Confirmed'),
(2, 1, 2, '2026-12-13', 'Confirmed'),
(3, 2, 1, '2026-12-14', 'Confirmed'),
(4, 2, 3, '2026-12-15', 'Confirmed'),
(5, 3, 4, '2026-12-10', 'Confirmed'),
(6, 3, 5, '2026-12-16', 'Pending'),
(7, 4, 6, '2026-12-11', 'Confirmed');



INSERT INTO Payments 
VALUES(1, 1, 500, 'Success', '2026-12-12 10:30:00'),
(2, 2, 500, 'Success', '2026-12-13 11:00:00'),
(3, 3, 300, 'Success', '2026-12-14 12:15:00'),
(4, 4, 300, 'Pending', '2026-12-15 13:00:00'),
(5, 5, 1000, 'Success', '2026-12-10 09:45:00'),
(6, 6, 1000, 'Pending', '2026-12-16 14:00:00'),
(7, 7, 250, 'Failed', '2026-12-11 15:30:00');


INSERT INTO Venues 
VALUES(5, 'Open Ground', 'Surat', 600);

INSERT INTO Organizers 
VALUES(5, 'Kishan Shah', 'kishan@gmail.com', '9876500005');

INSERT INTO Attendees 
VALUES(8, 'Riya Shah', 'riya@gmail.com', '9000000008');

INSERT INTO Events 
VALUES(7, 'Sports Day', '2027-01-15', 5, 5, 400, 600, 600);

INSERT INTO Tickets 
VALUES(8, 7, 8, '2026-12-16', 'Confirmed');

INSERT INTO Payments 
VALUES(8, 8, 400, 'Pending', NOW());


UPDATE Venues
SET capacity = 700
WHERE venue_id = 5;

UPDATE Organizers
SET phone_number = '9999900005'
WHERE organizer_id = 5;

UPDATE Attendees
SET phone_number = '9111111111'
WHERE attendee_id = 8;

UPDATE Events
SET ticket_price = 450 WHERE event_id = 7;

UPDATE Tickets
SET status = 'Cancelled'WHERE ticket_id = 8;

UPDATE Payments
SET payment_status = 'Success'
WHERE payment_id = 8;



SELECT * FROM Venues WHERE location = 'Jamnagar';

SELECT * FROM Organizers WHERE organizer_name LIKE '%Amit%';

SELECT * FROM Attendees WHERE name LIKE '%Ravi%';

SELECT * FROM Events WHERE event_name LIKE '%Music%';

SELECT * FROM Tickets WHERE event_id = 1;
SELECT * FROM Payments WHERE payment_status = 'Pending';



DELETE FROM Payments WHERE payment_id = 8;

DELETE FROM Tickets WHERE ticket_id = 8;

DELETE FROM Events WHERE event_id = 7;

DELETE FROM Attendees WHERE attendee_id = 8;

DELETE FROM Organizers WHERE organizer_id = 5;

DELETE FROM Venues WHERE venue_id = 5;



SELECT e.* FROM Events e JOIN Venues v
ON e.venue_id = v.venue_id
WHERE v.location = 'Jamnagar'
AND e.event_date >= CURDATE();

SELECT e.event_name, SUM(p.amount_paid) AS total_revenue FROM Events e
JOIN Tickets t
ON e.event_id = t.event_id
JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DISTINCT a.* FROM Attendees a JOIN Tickets t
ON a.attendee_id = t.attendee_id
WHERE t.booking_date >= CURDATE() - INTERVAL 7 DAY;


SELECT * FROM Events
WHERE MONTH(event_date) = 12
AND available_seats > total_seats * 0.50;


SELECT DISTINCT a.* FROM Attendees a LEFT JOIN Tickets t
ON a.attendee_id = t.attendee_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE t.ticket_id IS NOT NULL
OR p.payment_status = 'Pending';

SELECT * FROM Events WHERE NOT (available_seats = 0);


SELECT * FROM Events ORDER BY event_date ASC;


SELECT e.event_name, COUNT(t.attendee_id) AS total_attendees FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name;


SELECT e.event_name, COALESCE(SUM(
CASE
WHEN p.payment_status = 'Success'
THEN p.amount_paid
ELSE 0
END), 0) AS total_revenue
FROM Events e
LEFT JOIN Tickets t
ON e.event_id = t.event_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
GROUP BY e.event_id, e.event_name;


SELECT event_id, COUNT(*) AS total_bookings FROM Tickets
GROUP BY event_id
HAVING COUNT(*) > 1;


SELECT SUM(amount_paid) AS total_revenue FROM Payments
WHERE payment_status = 'Success';


SELECT e.event_name, COUNT(t.attendee_id) AS total_attendees FROM Events e
JOIN Tickets t
ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name
ORDER BY total_attendees DESC
LIMIT 1;

SELECT AVG(ticket_price) AS average_ticket_price FROM Events;

SELECT
MAX(ticket_price) AS highest_price,
MIN(ticket_price) AS lowest_price,
COUNT(*) AS total_events
FROM Events;


SELECT
t.ticket_id,
e.event_name,
a.name AS attendee_name,
p.payment_status
FROM Tickets t
JOIN Events e
ON t.event_id = e.event_id
JOIN Attendees a
ON t.attendee_id = a.attendee_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id;


SELECT
e.event_name,
e.event_date,
v.venue_name,
v.location
FROM Events e INNER JOIN Venues v
ON e.venue_id = v.venue_id;


SELECT
a.name,
e.event_name,
p.payment_status
FROM Attendees a
JOIN Tickets t
ON a.attendee_id = t.attendee_id
JOIN Events e
ON t.event_id = e.event_id
LEFT JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status IS NULL
OR p.payment_status <> 'Success';


SELECT
e.event_name,
t.ticket_id
FROM Tickets t RIGHT JOIN Events e
ON t.event_id = e.event_id WHERE t.ticket_id IS NULL;


SELECT
a.attendee_id,
a.name,
t.ticket_id,
t.event_id
FROM Attendees a LEFT JOIN Tickets t
ON a.attendee_id = t.attendee_id
UNION

SELECT
a.attendee_id,
a.name,
t.ticket_id,
t.event_id
FROM Attendees a RIGHT JOIN Tickets t ON a.attendee_id = t.attendee_id;



SELECT
e.event_id,
e.event_name
FROM Events e JOIN Tickets t ON e.event_id = t.event_id
JOIN Payments p
ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > (
    SELECT AVG(event_revenue)
    FROM (
        SELECT SUM(p2.amount_paid) AS event_revenue
        FROM Tickets t2
        JOIN Payments p2
        ON t2.ticket_id = p2.ticket_id
        WHERE p2.payment_status = 'Success'
        GROUP BY t2.event_id
    ) AS revenue_table
);


SELECT
a.attendee_id,
a.name
FROM Attendees a JOIN Tickets t
ON a.attendee_id = t.attendee_id
GROUP BY a.attendee_id, a.name
HAVING COUNT(DISTINCT t.event_id) > 1;



SELECT
o.organizer_id,
o.organizer_name,
COUNT(e.event_id) AS total_events
FROM Organizers o JOIN Events e
ON o.organizer_id = e.organizer_id
GROUP BY o.organizer_id, o.organizer_name
HAVING COUNT(e.event_id) > 3;


SELECT event_name, MONTH(event_date) AS event_month FROM Events;


SELECT event_name,
DATEDIFF(event_date, CURDATE()) AS days_remaining FROM Events
WHERE event_date >= CURDATE();


SELECT
payment_id,
DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS formatted_payment_date FROM Payments;


SELECT UPPER(organizer_name) AS organizer_name FROM Organizers;

SELECT TRIM(name) AS attendee_name FROM Attendees;

SELECT
name,
COALESCE(email, 'Not Provided') AS email FROM Attendees;


SELECT
event_name,
total_revenue,
RANK() OVER (
ORDER BY total_revenue DESC
) AS event_rank
FROM (
    SELECT
    e.event_id,
    e.event_name,
    COALESCE(SUM(
        CASE
        WHEN p.payment_status = 'Success'
        THEN p.amount_paid
        ELSE 0
        END
    ), 0) AS total_revenue
    FROM Events e
    LEFT JOIN Tickets t
    ON e.event_id = t.event_id
    LEFT JOIN Payments p
    ON t.ticket_id = p.ticket_id
    GROUP BY e.event_id, e.event_name) AS event_revenue;


SELECT
ticket_id,
booking_date,
COUNT(*) OVER (
ORDER BY booking_date, ticket_id) AS cumulative_ticket_sales  FROM Tickets;


SELECT
event_id,
ticket_id,
attendee_id,
COUNT(*) OVER (
PARTITION BY event_id
ORDER BY ticket_id ) AS running_attendee_total FROM Tickets;


SELECT
event_name,
total_seats,
available_seats,
CASE
    WHEN available_seats < total_seats * 0.20
    THEN 'High Demand'

    WHEN available_seats BETWEEN total_seats * 0.20
    AND total_seats * 0.50
    THEN 'Moderate Demand'

    ELSE 'Low Demand'
END AS demand_status FROM Events;


SELECT
payment_id,
payment_status,
CASE
    WHEN payment_status = 'Success'
    THEN 'Successful'

    WHEN payment_status = 'Failed'
    THEN 'Failed'

    ELSE 'Pending'
END AS payment_result FROM Payments;