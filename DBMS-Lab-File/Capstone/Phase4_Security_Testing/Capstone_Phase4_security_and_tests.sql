-- ============================================================================
-- CAPSTONE PHASE 4: RBAC Security, Transaction Rollback & Boundary Tests
-- ============================================================================
USE payroll_capstone_db;

CREATE ROLE IF NOT EXISTS 'hr_admin_role', 'employee_role';

GRANT ALL PRIVILEGES ON payroll_capstone_db.* TO 'hr_admin_role';

CREATE OR REPLACE VIEW vw_my_attendance AS
SELECT a.AttendanceID, a.EmployeeID, e.Name, a.AttendanceDate, a.CheckIn, a.CheckOut
FROM Attendance a
JOIN Employee e ON a.EmployeeID = e.EmployeeID
WHERE e.Email = SUBSTRING_INDEX(SESSION_USER(), '@', 1);

CREATE OR REPLACE VIEW vw_my_payroll AS
SELECT p.PayrollID, p.EmployeeID, e.Name, p.PayPeriod, p.GrossPay, p.TaxDeduction, p.NetPay
FROM Payroll p
JOIN Employee e ON p.EmployeeID = e.EmployeeID
WHERE e.Email = SUBSTRING_INDEX(SESSION_USER(), '@', 1);

GRANT SELECT ON payroll_capstone_db.vw_my_attendance TO 'employee_role';
GRANT SELECT ON payroll_capstone_db.vw_my_payroll TO 'employee_role';

SELECT EmployeeID, PayPeriod, NetPay FROM Payroll WHERE EmployeeID = 101 AND PayPeriod = '2026-10';

START TRANSACTION;
UPDATE Payroll SET NetPay = 99999.00 WHERE EmployeeID = 101 AND PayPeriod = '2026-10';
ROLLBACK;

SELECT EmployeeID, PayPeriod, NetPay FROM Payroll WHERE EmployeeID = 101 AND PayPeriod = '2026-10';
