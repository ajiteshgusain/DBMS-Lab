-- ============================================================================
-- CAPSTONE PHASE 1: 3NF Relational Schema & DDL Constraints
-- Student: Ajitesh Singh Gusain | Roll No: 2501630014 | CSE (Robotics & AI)
-- ============================================================================

DROP DATABASE IF EXISTS payroll_capstone_db;
CREATE DATABASE payroll_capstone_db;
USE payroll_capstone_db;

CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DeptID INT NOT NULL,
    DateOfJoining DATE NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    CheckIn TIME NOT NULL,
    CheckOut TIME,
    CONSTRAINT uq_emp_att_date UNIQUE (EmployeeID, AttendanceDate),
    CONSTRAINT chk_checkout_after_checkin CHECK (CheckOut IS NULL OR CheckOut >= CheckIn),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE LeaveRequest (
    LeaveID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    FromDate DATE NOT NULL,
    ToDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Pending' CHECK (Status IN ('Pending', 'Approved', 'Rejected')),
    CONSTRAINT chk_leave_dates CHECK (ToDate >= FromDate),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Salary (
    SalaryID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    BasicPay DECIMAL(10,2) NOT NULL CHECK (BasicPay > 0),
    Allowances DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (Allowances >= 0),
    EffectiveFrom DATE NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Payroll (
    PayrollID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    SalaryID INT NOT NULL,
    PayPeriod VARCHAR(7) NOT NULL,
    GrossPay DECIMAL(10,2) NOT NULL CHECK (GrossPay >= 0),
    TaxDeduction DECIMAL(10,2) NOT NULL CHECK (TaxDeduction >= 0),
    NetPay DECIMAL(10,2) NOT NULL CHECK (NetPay >= 0),
    CONSTRAINT uq_emp_pay_period UNIQUE (EmployeeID, PayPeriod),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (SalaryID) REFERENCES Salary(SalaryID)
);

DESCRIBE Department;
DESCRIBE Employee;
DESCRIBE Attendance;
DESCRIBE LeaveRequest;
DESCRIBE Salary;
DESCRIBE Payroll;
