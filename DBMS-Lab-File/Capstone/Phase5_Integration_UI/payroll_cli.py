#!/usr/bin/env python3
"""
Capstone Phase 5: Role-Based CLI Application for Employee Payroll & Attendance
Author: Ajitesh Singh Gusain (Roll No: 2501630014)
Course: B.Tech CSE (Robotics and AI) - ETCCMS304
"""

import os
import sys

try:
    import mysql.connector
    from mysql.connector import Error
except ImportError:
    print("Error: mysql-connector-python is not installed. Run: pip install mysql-connector-python")
    sys.exit(1)


def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "payroll_capstone_db")
    )


def hr_admin_menu(conn):
    cursor = conn.cursor(dictionary=True)
    while True:
        print("\n=== HR / ADMIN PORTAL ===")
        print("1. View All Employees")
        print("2. Log Employee Attendance")
        print("3. Process Monthly Payroll (Stored Procedure)")
        print("4. Generate Late-Marks Report (> 09:30:00)")
        print("5. Generate Monthly Payroll Summary")
        print("0. Logout")
        choice = input("Select option: ").strip()

        if choice == "1":
            cursor.execute(
                "SELECT e.EmployeeID, e.Name, d.DeptName, e.DateOfJoining, e.Email "
                "FROM Employee e JOIN Department d ON e.DeptID = d.DeptID ORDER BY e.EmployeeID"
            )
            for row in cursor.fetchall():
                print(row)

        elif choice == "2":
            try:
                emp_id = int(input("Employee ID: "))
                att_date = input("Attendance Date (YYYY-MM-DD): ").strip()
                check_in = input("Check-In Time (HH:MM:SS): ").strip()
                check_out = input("Check-Out Time (HH:MM:SS): ").strip()
                cursor.execute(
                    "INSERT INTO Attendance (EmployeeID, AttendanceDate, CheckIn, CheckOut) VALUES (%s, %s, %s, %s)",
                    (emp_id, att_date, check_in, check_out)
                )
                conn.commit()
                print("Attendance logged successfully.")
            except Error as err:
                conn.rollback()
                print(f"Database Constraint Error: {err}")

        elif choice == "3":
            try:
                emp_id = int(input("Employee ID: "))
                period = input("Pay Period (YYYY-MM): ").strip()
                cursor.callproc("sp_process_employee_payroll", [emp_id, period])
                conn.commit()
                print(f"Payroll generated for Employee {emp_id} ({period}).")
            except Error as err:
                conn.rollback()
                print(f"Payroll Processing Error: {err}")

        elif choice == "4":
            cursor.execute(
                "SELECT e.EmployeeID, e.Name, a.AttendanceDate, a.CheckIn, TIMEDIFF(a.CheckIn, '09:30:00') AS LateBy "
                "FROM Attendance a JOIN Employee e ON a.EmployeeID = e.EmployeeID "
                "WHERE a.CheckIn > '09:30:00' ORDER BY a.AttendanceDate"
            )
            for row in cursor.fetchall():
                print(row)

        elif choice == "5":
            cursor.execute(
                "SELECT p.PayPeriod, e.EmployeeID, e.Name, p.GrossPay, p.TaxDeduction, p.NetPay "
                "FROM Payroll p JOIN Employee e ON p.EmployeeID = e.EmployeeID "
                "ORDER BY p.PayPeriod, e.EmployeeID"
            )
            for row in cursor.fetchall():
                print(row)

        elif choice == "0":
            break
    cursor.close()


def employee_menu(conn, emp_id: int):
    cursor = conn.cursor(dictionary=True)
    while True:
        print(f"\n=== EMPLOYEE SELF-SERVICE PORTAL (ID: {emp_id}) ===")
        print("1. View My Attendance Records")
        print("2. View My Salary Slips")
        print("3. Apply for Leave")
        print("0. Logout")
        choice = input("Select option: ").strip()

        if choice == "1":
            cursor.execute(
                "SELECT AttendanceDate, CheckIn, CheckOut FROM Attendance WHERE EmployeeID = %s ORDER BY AttendanceDate",
                (emp_id,)
            )
            for row in cursor.fetchall():
                print(row)

        elif choice == "2":
            cursor.execute(
                "SELECT PayPeriod, GrossPay, TaxDeduction, NetPay FROM Payroll WHERE EmployeeID = %s ORDER BY PayPeriod",
                (emp_id,)
            )
            for row in cursor.fetchall():
                print(row)

        elif choice == "3":
            try:
                from_dt = input("From Date (YYYY-MM-DD): ").strip()
                to_dt = input("To Date (YYYY-MM-DD): ").strip()
                cursor.execute(
                    "INSERT INTO LeaveRequest (EmployeeID, FromDate, ToDate, Status) VALUES (%s, %s, %s, 'Pending')",
                    (emp_id, from_dt, to_dt)
                )
                conn.commit()
                print("Leave request submitted (Status: Pending).")
            except Error as err:
                conn.rollback()
                print(f"Leave Validation Error: {err}")

        elif choice == "0":
            break
    cursor.close()


def main():
    print("============================================================")
    print("  Employee Payroll & Attendance Management System (CLI)")
    print("  Ajitesh Singh Gusain | Roll No: 2501630014 | ETCCMS304")
    print("============================================================")
    try:
        conn = get_connection()
    except Error as err:
        print(f"Connection failed: {err}")
        return

    role = input("Login Role ([1] HR/Admin, [2] Employee): ").strip()
    if role == "1":
        hr_admin_menu(conn)
    elif role == "2":
        emp_id = int(input("Enter your Employee ID (e.g., 101): "))
        employee_menu(conn, emp_id)
    else:
        print("Invalid role selected.")

    conn.close()


if __name__ == "__main__":
    main()
