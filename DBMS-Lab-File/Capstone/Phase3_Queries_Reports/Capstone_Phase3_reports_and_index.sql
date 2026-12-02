-- ============================================================================
-- CAPSTONE PHASE 3: Analytical Reports & Index Execution Plan Comparison
-- ============================================================================
USE payroll_capstone_db;

SELECT e.EmployeeID,
       e.Name,
       d.DeptName,
       DATE_FORMAT(a.AttendanceDate, '%Y-%m') AS MonthPeriod,
       COUNT(a.AttendanceID) AS DaysPresent,
       COALESCE((
           SELECT SUM(DATEDIFF(l.ToDate, l.FromDate) + 1)
           FROM LeaveRequest l
           WHERE l.EmployeeID = e.EmployeeID
             AND l.Status = 'Approved'
             AND DATE_FORMAT(l.FromDate, '%Y-%m') = DATE_FORMAT(a.AttendanceDate, '%Y-%m')
       ), 0) AS ApprovedLeaveDays
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
LEFT JOIN Attendance a ON e.EmployeeID = a.EmployeeID
GROUP BY e.EmployeeID, e.Name, d.DeptName, DATE_FORMAT(a.AttendanceDate, '%Y-%m')
ORDER BY MonthPeriod, e.EmployeeID;

SELECT p.PayrollID,
       p.PayPeriod,
       e.EmployeeID,
       e.Name AS EmployeeName,
       d.DeptName,
       s.BasicPay,
       s.Allowances,
       p.GrossPay,
       p.TaxDeduction,
       p.NetPay
FROM Payroll p
JOIN Employee e ON p.EmployeeID = e.EmployeeID
JOIN Department d ON e.DeptID = d.DeptID
JOIN Salary s ON p.SalaryID = s.SalaryID
ORDER BY p.PayPeriod, e.EmployeeID;

SELECT e.EmployeeID,
       e.Name,
       d.DeptName,
       a.AttendanceDate,
       a.CheckIn,
       TIMEDIFF(a.CheckIn, '09:30:00') AS LateBy
FROM Attendance a
JOIN Employee e ON a.EmployeeID = e.EmployeeID
JOIN Department d ON e.DeptID = d.DeptID
WHERE a.CheckIn > '09:30:00'
ORDER BY a.AttendanceDate, LateBy DESC;

EXPLAIN SELECT * FROM Attendance WHERE CheckIn > '09:30:00';

CREATE INDEX idx_attendance_checkin ON Attendance(CheckIn);
CREATE INDEX idx_payroll_period ON Payroll(PayPeriod);

EXPLAIN SELECT * FROM Attendance WHERE CheckIn > '09:30:00';
