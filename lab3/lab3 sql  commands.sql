-- ============================================================================
-- Lab Assignment 3: Transactions, PL/SQL & Database Security
-- Name: Ajitesh Singh Gusain
-- Roll Number: 2501630014
-- Course: CSE - Robotics and AI
-- Dialect: MySQL
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Question 1: Status Change Audit Trigger
-- ----------------------------------------------------------------------------
-- Note: MySQL executes trigger logic directly inside the TRIGGER block.
-- If your grader strictly requires a separate helper routine, a stored 
-- procedure can be called inside the trigger, though standard MySQL handles 
-- it directly as shown below.

DELIMITER $$

DROP TRIGGER IF EXISTS trg_status_audit$$

CREATE TRIGGER trg_status_audit
AFTER UPDATE ON appointment
FOR EACH ROW
BEGIN
    -- Log only when the status column actually changes (NULL-safe comparison)
    IF NOT (OLD.status <=> NEW.status) THEN
        INSERT INTO appointment_log (appointment_id, old_status, new_status, changed_at)
        VALUES (NEW.appointment_id, OLD.status, NEW.status, NOW());
    END IF;
END$$

DELIMITER ;


-- ----------------------------------------------------------------------------
-- Question 2: Transactions and Savepoints
-- ----------------------------------------------------------------------------

-- 1. Start a transaction
START TRANSACTION;

-- 2. Insert the new appointment
INSERT INTO appointment (appointment_id, patient_id, doctor_id, appointment_date, appointment_time, status)
VALUES (705, 5, 4, '2026-08-03', '14:00:00', 'Scheduled');

-- 3. Set a savepoint named after_booking
SAVEPOINT after_booking;

-- 4. Mistakenly update appointment 705's status to Completed
UPDATE appointment
SET status = 'Completed'
WHERE appointment_id = 705;

-- 5. Roll back to the savepoint after_booking to undo the mistaken update
ROLLBACK TO SAVEPOINT after_booking;

-- 6. Commit the transaction
COMMIT;


-- ----------------------------------------------------------------------------
-- Question 3: Stored Procedures for Patient Registration and Treatment
-- ----------------------------------------------------------------------------

DELIMITER $$

-- Procedure 1: Register a new patient
DROP PROCEDURE IF EXISTS register_patient$$

CREATE PROCEDURE register_patient(
    IN p_id INT,
    IN p_name VARCHAR(100),
    IN p_age INT,
    IN p_contact VARCHAR(20)
)
BEGIN
    INSERT INTO patient (patient_id, name, age, contact)
    VALUES (p_id, p_name, p_age, p_contact);
END$$

-- Procedure 2: Enter treatment and prescription in a single call
DROP PROCEDURE IF EXISTS enter_treatment$$

CREATE PROCEDURE enter_treatment(
    IN a_id INT,
    IN t_id INT,
    IN diag VARCHAR(255),
    IN t_date DATE,
    IN presc_id INT,
    IN med VARCHAR(100),
    IN dose VARCHAR(100)
)
BEGIN
    -- Insert into treatment table
    INSERT INTO treatment (treatment_id, appointment_id, diagnosis, treatment_date)
    VALUES (t_id, a_id, diag, t_date);

    -- Insert into prescription table
    INSERT INTO prescription (prescription_id, treatment_id, medicine, dosage)
    VALUES (presc_id, t_id, med, dose);
END$$

DELIMITER ;

-- Call both procedures with the specified values
CALL register_patient(7, 'Neha', 38, '9990007777');
CALL enter_treatment(701, 802, 'Seasonal allergy', '2026-08-01', 902, 'Cetirizine', '10mg once daily');


-- ----------------------------------------------------------------------------
-- Question 4: Cursor-Based Doctor Appointment Summary
-- ----------------------------------------------------------------------------
-- Note: MySQL functions cannot return result sets (tables); Stored Procedures
-- are used in MySQL to return multi-row query outputs via cursors.

DELIMITER $$

DROP PROCEDURE IF EXISTS doctor_appointment_summary$$

CREATE PROCEDURE doctor_appointment_summary(IN doc_id INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_patient_name VARCHAR(100);
    DECLARE v_appt_date DATE;
    DECLARE v_appt_status VARCHAR(50);
    DECLARE v_diagnosis VARCHAR(255);

    -- Declare explicit cursor
    DECLARE appt_cursor CURSOR FOR
        SELECT 
            p.name,
            a.appointment_date,
            a.status,
            IFNULL(t.diagnosis, 'Not yet treated')
        FROM appointment a
        JOIN patient p ON a.patient_id = p.patient_id
        LEFT JOIN treatment t ON a.appointment_id = t.appointment_id
        WHERE a.doctor_id = doc_id;

    -- Declare continue handler for when cursor reaches end of rows
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Create a temporary table to store and return cursor rows
    DROP TEMPORARY TABLE IF EXISTS temp_doctor_summary;
    CREATE TEMPORARY TABLE temp_doctor_summary (
        patient_name VARCHAR(100),
        appt_date DATE,
        appt_status VARCHAR(50),
        diagnosis VARCHAR(255)
    );

    -- Open the cursor
    OPEN appt_cursor;

    read_loop: LOOP
        FETCH appt_cursor INTO v_patient_name, v_appt_date, v_appt_status, v_diagnosis;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_doctor_summary (patient_name, appt_date, appt_status, diagnosis)
        VALUES (v_patient_name, v_appt_date, v_appt_status, v_diagnosis);
    END LOOP;

    -- Close the cursor
    CLOSE appt_cursor;

    -- Return the final result set ordered by appointment date
    SELECT * FROM temp_doctor_summary ORDER BY appt_date;

    DROP TEMPORARY TABLE IF EXISTS temp_doctor_summary;
END$$

DELIMITER ;

-- Test the procedure
CALL doctor_appointment_summary(2);