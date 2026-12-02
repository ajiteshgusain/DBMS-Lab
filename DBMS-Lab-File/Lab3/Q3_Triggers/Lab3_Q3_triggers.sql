USE hospital_db;

CREATE TABLE AppointmentLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT,
    OldStatus VARCHAR(20),
    NewStatus VARCHAR(20),
    ChangedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_no_double_booking
BEFORE INSERT ON Appointment
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM Appointment
        WHERE DoctorID = NEW.DoctorID
          AND AppointmentDate = NEW.AppointmentDate
          AND AppointmentTime = NEW.AppointmentTime
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Doctor already booked at this date and time';
    END IF;
END//

CREATE TRIGGER trg_status_audit
AFTER UPDATE ON Appointment
FOR EACH ROW
BEGIN
    IF OLD.Status <> NEW.Status THEN
        INSERT INTO AppointmentLog (AppointmentID, OldStatus, NewStatus, ChangedAt)
        VALUES (OLD.AppointmentID, OLD.Status, NEW.Status, NOW());
    END IF;
END//
DELIMITER ;

UPDATE Appointment SET Status = 'Completed' WHERE AppointmentID = 501;
SELECT * FROM AppointmentLog;
