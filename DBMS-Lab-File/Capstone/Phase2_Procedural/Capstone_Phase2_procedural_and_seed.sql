-- ============================================================================
-- CAPSTONE PHASE 2: Triggers, Stored Procedures/Functions & Realistic Seed Data
-- ============================================================================
USE payroll_capstone_db;

DELIMITER //

CREATE TRIGGER trg_prevent_overlapping_leave
BEFORE INSERT ON LeaveRequest
FOR EACH ROW
BEGIN
    IF NEW.Status = 'Approved' AND EXISTS (
        SELECT 1 FROM LeaveRequest
        WHERE EmployeeID = NEW.EmployeeID
          AND Status = 'Approved'
          AND NEW.FromDate <= ToDate
          AND NEW.ToDate >= FromDate
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Overlapping approved leave dates detected for this employee.';
    END IF;
END//

CREATE TRIGGER trg_prevent_overlapping_leave_update
BEFORE UPDATE ON LeaveRequest
FOR EACH ROW
BEGIN
    IF NEW.Status = 'Approved' AND EXISTS (
        SELECT 1 FROM LeaveRequest
        WHERE EmployeeID = NEW.EmployeeID
          AND LeaveID <> OLD.LeaveID
          AND Status = 'Approved'
          AND NEW.FromDate <= ToDate
          AND NEW.ToDate >= FromDate
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Overlapping approved leave dates detected on update.';
    END IF;
END//

CREATE FUNCTION fn_calculate_tax(p_gross DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    IF p_gross > 40000.00 THEN
        RETURN ROUND((p_gross - 40000.00) * 0.10, 2);
    ELSE
        RETURN 0.00;
    END IF;
END//

CREATE PROCEDURE sp_process_employee_payroll(
    IN p_emp_id INT,
    IN p_pay_period VARCHAR(7)
)
BEGIN
    DECLARE v_salary_id INT;
    DECLARE v_basic DECIMAL(10,2);
    DECLARE v_allow DECIMAL(10,2);
    DECLARE v_gross DECIMAL(10,2);
    DECLARE v_tax DECIMAL(10,2);
    DECLARE v_net DECIMAL(10,2);

    SELECT SalaryID, BasicPay, Allowances
    INTO v_salary_id, v_basic, v_allow
    FROM Salary
    WHERE EmployeeID = p_emp_id
    ORDER BY EffectiveFrom DESC
    LIMIT 1;

    IF v_salary_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No active salary record found for employee.';
    END IF;

    SET v_gross = v_basic + v_allow;
    SET v_tax = fn_calculate_tax(v_gross);
    SET v_net = v_gross - v_tax;

    INSERT INTO Payroll (EmployeeID, SalaryID, PayPeriod, GrossPay, TaxDeduction, NetPay)
    VALUES (p_emp_id, v_salary_id, p_pay_period, v_gross, v_tax, v_net);
END//

DELIMITER ;

INSERT INTO Department VALUES
(1, 'Robotics & Automation'),
(2, 'Artificial Intelligence'),
(3, 'Cloud Infrastructure'),
(4, 'Human Resources');

INSERT INTO Employee VALUES
(101, 'Ajitesh Singh Gusain', 1, '2025-01-15', 'ajitesh.gusain@techcorp.in'),
(102, 'Aarav Sharma', 1, '2025-02-01', 'aarav.sharma@techcorp.in'),
(103, 'Diya Verma', 2, '2025-02-10', 'diya.verma@techcorp.in'),
(104, 'Rohan Nair', 2, '2025-03-01', 'rohan.nair@techcorp.in'),
(105, 'Ananya Iyer', 3, '2025-03-15', 'ananya.iyer@techcorp.in'),
(106, 'Kabir Mehta', 3, '2025-04-01', 'kabir.mehta@techcorp.in'),
(107, 'Sneha Patel', 4, '2025-04-12', 'sneha.patel@techcorp.in'),
(108, 'Vikram Rao', 1, '2025-05-01', 'vikram.rao@techcorp.in'),
(109, 'Meera Joshi', 2, '2025-05-20', 'meera.joshi@techcorp.in'),
(110, 'Nikhil Das', 3, '2025-06-01', 'nikhil.das@techcorp.in');

INSERT INTO Salary (EmployeeID, BasicPay, Allowances, EffectiveFrom) VALUES
(101, 50000.00, 5000.00, '2026-01-01'),
(102, 45000.00, 4500.00, '2026-01-01'),
(103, 60000.00, 6000.00, '2026-01-01'),
(104, 42000.00, 4000.00, '2026-01-01'),
(105, 55000.00, 5500.00, '2026-01-01'),
(106, 35000.00, 3000.00, '2026-01-01'),
(107, 48000.00, 4800.00, '2026-01-01'),
(108, 52000.00, 5000.00, '2026-01-01'),
(109, 46000.00, 4500.00, '2026-01-01'),
(110, 38000.00, 3500.00, '2026-01-01');

INSERT INTO Attendance (EmployeeID, AttendanceDate, CheckIn, CheckOut) VALUES
(101, '2026-08-03', '09:10:00', '18:05:00'),
(101, '2026-08-04', '09:15:00', '18:10:00'),
(101, '2026-08-05', '09:42:00', '18:20:00'),
(102, '2026-08-03', '09:05:00', '18:00:00'),
(102, '2026-08-04', '09:50:00', '18:30:00'),
(103, '2026-08-03', '08:55:00', '17:55:00'),
(103, '2026-08-04', '09:00:00', '18:00:00'),
(104, '2026-08-03', '09:48:00', '18:15:00'),
(105, '2026-08-03', '09:12:00', '18:00:00'),
(106, '2026-08-03', '09:20:00', '18:10:00'),
(107, '2026-08-03', '09:05:00', '18:00:00'),
(108, '2026-08-03', '09:38:00', '18:15:00'),
(109, '2026-08-03', '09:18:00', '18:05:00'),
(110, '2026-08-03', '09:25:00', '18:10:00'),
(101, '2026-09-01', '09:08:00', '18:00:00'),
(101, '2026-09-02', '09:12:00', '18:05:00'),
(102, '2026-09-01', '09:45:00', '18:20:00'),
(103, '2026-09-01', '09:02:00', '18:00:00'),
(104, '2026-09-01', '09:15:00', '18:05:00'),
(105, '2026-09-01', '09:55:00', '18:35:00'),
(106, '2026-09-01', '09:10:00', '18:00:00'),
(107, '2026-09-01', '09:05:00', '18:00:00'),
(108, '2026-09-01', '09:14:00', '18:05:00'),
(109, '2026-09-01', '09:40:00', '18:15:00'),
(110, '2026-09-01', '09:11:00', '18:00:00'),
(101, '2026-10-05', '09:05:00', '18:00:00'),
(101, '2026-10-06', '09:10:00', '18:05:00'),
(102, '2026-10-05', '09:15:00', '18:00:00'),
(103, '2026-10-05', '09:36:00', '18:10:00'),
(104, '2026-10-05', '09:20:00', '18:05:00'),
(105, '2026-10-05', '09:08:00', '18:00:00'),
(106, '2026-10-05', '09:52:00', '18:25:00'),
(107, '2026-10-05', '09:04:00', '18:00:00'),
(108, '2026-10-05', '09:12:00', '18:00:00'),
(109, '2026-10-05', '09:16:00', '18:05:00'),
(110, '2026-10-05', '09:44:00', '18:20:00');

INSERT INTO LeaveRequest (EmployeeID, FromDate, ToDate, Status) VALUES
(101, '2026-08-06', '2026-08-07', 'Approved'),
(102, '2026-09-02', '2026-09-03', 'Approved'),
(103, '2026-10-06', '2026-10-06', 'Pending'),
(104, '2026-08-04', '2026-08-05', 'Approved'),
(105, '2026-09-02', '2026-09-02', 'Rejected');

CALL sp_process_employee_payroll(101, '2026-08');
CALL sp_process_employee_payroll(102, '2026-08');
CALL sp_process_employee_payroll(103, '2026-08');
CALL sp_process_employee_payroll(104, '2026-08');
CALL sp_process_employee_payroll(105, '2026-08');
CALL sp_process_employee_payroll(106, '2026-08');
CALL sp_process_employee_payroll(107, '2026-08');
CALL sp_process_employee_payroll(108, '2026-08');
CALL sp_process_employee_payroll(109, '2026-08');
CALL sp_process_employee_payroll(110, '2026-08');

CALL sp_process_employee_payroll(101, '2026-09');
CALL sp_process_employee_payroll(102, '2026-09');
CALL sp_process_employee_payroll(103, '2026-09');
CALL sp_process_employee_payroll(104, '2026-09');
CALL sp_process_employee_payroll(105, '2026-09');
CALL sp_process_employee_payroll(106, '2026-09');
CALL sp_process_employee_payroll(107, '2026-09');
CALL sp_process_employee_payroll(108, '2026-09');
CALL sp_process_employee_payroll(109, '2026-09');
CALL sp_process_employee_payroll(110, '2026-09');

CALL sp_process_employee_payroll(101, '2026-10');
CALL sp_process_employee_payroll(102, '2026-10');
CALL sp_process_employee_payroll(103, '2026-10');
CALL sp_process_employee_payroll(104, '2026-10');
CALL sp_process_employee_payroll(105, '2026-10');
CALL sp_process_employee_payroll(106, '2026-10');
CALL sp_process_employee_payroll(107, '2026-10');
CALL sp_process_employee_payroll(108, '2026-10');
CALL sp_process_employee_payroll(109, '2026-10');
CALL sp_process_employee_payroll(110, '2026-10');
