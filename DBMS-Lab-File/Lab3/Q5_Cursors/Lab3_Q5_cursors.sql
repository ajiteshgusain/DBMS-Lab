USE hospital_db;

DELIMITER //
CREATE PROCEDURE DoctorAppointmentSummary(IN doc_id INT)
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_name VARCHAR(100);
    DECLARE v_date DATE;
    DECLARE v_status VARCHAR(20);
    DECLARE v_diag VARCHAR(200);

    DECLARE cur CURSOR FOR
        SELECT p.Name, a.AppointmentDate, a.Status, COALESCE(t.Diagnosis, 'Not yet treated')
        FROM Appointment a
        JOIN Patient p ON a.PatientID = p.PatientID
        LEFT JOIN Treatment t ON a.AppointmentID = t.AppointmentID
        WHERE a.DoctorID = doc_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_name, v_date, v_status, v_diag;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        SELECT CONCAT(v_name, ' | ', v_date, ' | ', v_status, ' | ', v_diag) AS Summary;
    END LOOP;
    CLOSE cur;
END//
DELIMITER ;

CALL DoctorAppointmentSummary(1);
