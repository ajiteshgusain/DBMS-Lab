USE hospital_db;

CREATE ROLE IF NOT EXISTS 'receptionist_role', 'doctor_role', 'admin_role';

GRANT SELECT, INSERT ON hospital_db.Appointment TO 'receptionist_role';
GRANT SELECT, INSERT ON hospital_db.Patient TO 'receptionist_role';

GRANT SELECT, UPDATE ON hospital_db.Treatment TO 'doctor_role';
GRANT SELECT, UPDATE ON hospital_db.Prescription TO 'doctor_role';

GRANT ALL PRIVILEGES ON hospital_db.* TO 'admin_role';

PREPARE search_stmt FROM 'SELECT a.AppointmentID, a.AppointmentDate, a.Status FROM Appointment a JOIN Patient p ON a.PatientID = p.PatientID WHERE p.Name = ?';
SET @name = 'Rahul';
EXECUTE search_stmt USING @name;
DEALLOCATE PREPARE search_stmt;
