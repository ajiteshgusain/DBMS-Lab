-- Run across two concurrent MySQL sessions (Session A & Session B)
INSERT INTO Appointment VALUES (503, 3, 2, '2026-08-02', '11:00:00', 'Scheduled');

-- SESSION A:
-- START TRANSACTION;
-- UPDATE Appointment SET Status = 'Completed' WHERE AppointmentID = 501;
-- UPDATE Appointment SET Status = 'Completed' WHERE AppointmentID = 503;

-- SESSION B:
-- START TRANSACTION;
-- UPDATE Appointment SET Status = 'Cancelled' WHERE AppointmentID = 503;
-- UPDATE Appointment SET Status = 'Cancelled' WHERE AppointmentID = 501;
