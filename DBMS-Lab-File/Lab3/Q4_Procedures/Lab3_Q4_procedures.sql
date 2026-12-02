USE hospital_db;

DELIMITER //
CREATE PROCEDURE RegisterPatient(IN p_id INT, IN p_name VARCHAR(100), IN p_age INT, IN p_contact VARCHAR(15))
BEGIN
    INSERT INTO Patient VALUES (p_id, p_name, p_age, p_contact);
END//

CREATE PROCEDURE EnterTreatment(IN a_id INT, IN t_id INT, IN diag VARCHAR(200), IN presc_id INT, IN med VARCHAR(100), IN dose VARCHAR(50))
BEGIN
    INSERT INTO Treatment VALUES (t_id, a_id, diag, CURDATE());
    INSERT INTO Prescription VALUES (presc_id, t_id, med, dose);
END//
DELIMITER ;

CALL RegisterPatient(7, 'Neha', 38, '9990007777');
CALL EnterTreatment(501, 601, 'Seasonal allergy', 701, 'Cetirizine', '10mg once daily');
