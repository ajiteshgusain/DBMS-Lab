USE hospital_db;

INSERT INTO Doctor VALUES
(1, 'Dr. Nair', 'Cardiology'),
(2, 'Dr. Kapoor', 'Orthopedics'),
(3, 'Dr. Basu', 'Pediatrics'),
(4, 'Dr. Rao', 'Dermatology');

INSERT INTO Patient VALUES
(1, 'Rahul', 34, '9811100001'),
(2, 'Sneha', 29, '9811100002'),
(3, 'Amit', 45, '9811100003'),
(4, 'Kavita', 52, '9811100004'),
(5, 'Sanjay', 40, '9811100005'),
(6, 'Priya', 61, '9811100006');

START TRANSACTION;
INSERT INTO Appointment VALUES (501, 1, 1, '2026-08-01', '10:00:00', 'Scheduled');
SAVEPOINT after_booking;
ROLLBACK TO SAVEPOINT after_booking;
COMMIT;
