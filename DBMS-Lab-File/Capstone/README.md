# Capstone Project: Employee Payroll & Attendance Management System

- **Developer:** Ajitesh Singh Gusain (`2501630014`)
- **Programme:** B.Tech CSE (Robotics and AI)
- **Course:** Database Management Systems Lab (`ETCCMS304`)

## Architecture Overview
Built sequentially across all five phases specified in Chapter 7 & Appendix A:
1. **Phase 1 (`Phase1_Schema/`):** 3NF-normalized relational schema (`Department`, `Employee`, `Attendance`, `LeaveRequest`, `Salary`, `Payroll`) with ER diagram and DDL constraints.
2. **Phase 2 (`Phase2_Procedural/`):** Stored functions/procedures (`fn_calculate_tax`, `sp_process_employee_payroll`) and triggers (`trg_prevent_overlapping_leave`) plus 10 employees across 3 months of realistic attendance/leave/payroll data.
3. **Phase 3 (`Phase3_Queries_Reports/`):** Monthly Attendance Summary, Employee Salary Slip, Late-Marks Report, and `EXPLAIN` index optimization benchmarks.
4. **Phase 4 (`Phase4_Security_Testing/`):** Role-Based Access Control (`hr_admin_role`, `employee_role`), transaction rollback safety tests, and boundary/negative test suite.
5. **Phase 5 (`Phase5_Integration_UI/`):** Interactive Python CLI application (`payroll_cli.py`) connecting directly to the MySQL backend with role-based authentication and parameterized queries.

## Quick Execution Steps
```bash
mysql -u root -p < Capstone/Phase1_Schema/Capstone_Phase1_schema.sql
mysql -u root -p < Capstone/Phase2_Procedural/Capstone_Phase2_procedural_and_seed.sql
mysql -u root -p < Capstone/Phase3_Queries_Reports/Capstone_Phase3_reports_and_index.sql
mysql -u root -p < Capstone/Phase4_Security_Testing/Capstone_Phase4_security_and_tests.sql
python Capstone/Phase5_Integration_UI/payroll_cli.py
```
