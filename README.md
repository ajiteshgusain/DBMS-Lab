Database Management Systems Lab (ETCCMS304)

Programme: B.Tech Computer Science and Engineering

Course Code: ETCCMS304 (L-T-P/Credits: 3-0-2 / 4 Credits)

Department: Department of Computer Science and Engineering

This repository contains the complete, executable scripts, database schemas, ER/EER diagrams, execution traces, and comparative evaluations for Labs 1 through 4 of the Database Management Systems Lab.

🛠️ Environment & Prerequisites

To execute the scripts and reproduce the outputs in this repository, ensure the following tools are installed and configured:

Operating System: Windows 11 or WSL2 Ubuntu 24.04

Relational Database Engine: MySQL Server 8.x (required for Window Functions, CTEs, and Roles in Labs 1–3)

GUI & Modeling Tools: MySQL Workbench (ER/EER diagrams & schema visualization), draw.io

NoSQL Database Engine: MongoDB Community Server & mongosh (required for Lab 4)

NoSQL GUI & Cloud: MongoDB Compass & MongoDB Atlas (Free Tier M0 / M10 concepts)

Editor: Visual Studio Code (with MySQL/SQLTools extensions)

Database Setup (MySQL)

Before running Labs 1–3, initialize a dedicated lab user and database (never run scripts against a shared or production database):

CREATE USER 'dbms_lab'@'localhost' IDENTIFIED BY 'your_secure_password';
CREATE DATABASE dbms_lab;
GRANT ALL PRIVILEGES ON dbms_lab.* TO 'dbms_lab'@'localhost';
FLUSH PRIVILEGES;


📂 Repository Folder Structure

This repository adheres to the standard departmental submission layout:

DBMS-Lab/
├── README.md
├── .gitignore
├── common/
│   ├── screenshots/
│   ├── reports/
│   └── sample-data/
├── Lab1/
│   ├── Q1_Hierarchical_Model/
│   ├── Q2_Network_Model/
│   ├── Q3_Relational_Model/
│   ├── Q4_ER_Model/
│   ├── Q5_EER_Model/
│   ├── Q6_OO_Model/
│   └── Q7_Comparative_Synthesis/
├── Lab2/
│   ├── Q1_DDL/
│   ├── Q2_DML/
│   ├── Q3_Queries/
│   ├── Q4_Joins/
│   ├── Q5_Subqueries_SetOps/
│   ├── Q6_View_Index/
│   └── Q7_Window_CTE/
├── Lab3/
│   ├── Q1_DDL/
│   ├── Q2_Transactions/
│   ├── Q3_Triggers/
│   ├── Q4_Procedures/
│   ├── Q5_Cursors/
│   ├── Q6_Locking_Deadlock/
│   └── Q7_RBAC_Security/
└── Lab4/
    ├── Q1_Schema_Design/
    ├── Q2_CRUD/
    ├── Q3_Aggregation/
    ├── Q4_Indexing/
    ├── Q5_KeyValue_Design/
    ├── Q6_Atlas_Deployment/
    └── Q7_ETL_Pipeline/


📚 Lab Modules Overview & Execution Guide

🔹 Lab 1: Data Modeling Across Database Models (CO1)

Domain: Library Management System (Library, Staff, Member, Book, Loan, Reservation)

Objective: Represent and compare the same real-world domain across six data paradigms of increasing expressive power to analyze redundancy, M:N relationship handling, and structural flexibility.

Contents:

Q1_Hierarchical_Model/: Tree structure (Library → Staff → Member → Loan) demonstrating 1:N parent-child constraints and reservation duplication.

Q2_Network_Model/: CODASYL owner-member set definitions resolving the Book ↔ Member M:N case via a Reservation junction record.

Q3_Relational_Model/: Normalized SQL DDL (CREATE TABLE) defining Primary Keys, Candidate Keys (UNIQUE), and Foreign Keys.

Q4_ER_Model/: Chen-notation Entity-Relationship diagram mapping strong/weak entities (Loan) and cardinalities back to Q3.

Q5_EER_Model/: Enhanced ER model introducing Staff generalization/specialization (Librarian, Admin) and Approval aggregation linked to Audit_Log.

Q6_OO_Model/: UML Class Diagram demonstrating inheritance (Person superclass) and method encapsulation (issue(), returnBook()).

Q7_Comparative_Synthesis/: 7-metric evaluation matrix comparing all paradigms and justifying the Relational Model for production deployment.

How to Run (Q3 Relational Schema):

mysql -u dbms_lab -p dbms_lab < Lab1/Q3_Relational_Model/Lab1_Q3_relational_schema.sql


🔹 Lab 2: SQL Queries & Advanced Operations (CO2)

Domain: College Record Management System (Student, Faculty, Course, Exam)

Objective: Build a fixed relational schema in Q1, populate it in Q2, and progressively execute complex analytical SQL queries across Q3–Q7 without altering the underlying table structure.

Contents:

Q1_DDL/: Mandatory baseline schema creation with PRIMARY KEY, FOREIGN KEY, NOT NULL, and UNIQUE constraints verified via DESCRIBE.

Q2_DML/: Bulk INSERT statements (8 Students, 4 Faculty, 5 Courses, 12 Exams), UPDATE, DELETE, and intentional foreign-key violation testing (ERROR 1452).

Q3_Queries/: Filtering (WHERE), sorting (ORDER BY), and aggregate functions (AVG, MAX with GROUP BY).

Q4_Joins/: INNER JOIN, LEFT JOIN (exposing students with zero exams), RIGHT JOIN (exposing courses with zero exams), and SELF JOIN on Faculty.

Q5_Subqueries_SetOps/: Correlated/nested subquery rewrites of Q4 joins alongside UNION, INTERSECT, and EXCEPT set operations.

Q6_View_Index/: Reusable CourseAverages view and B-tree index (idx_exam_courseid) benchmarked with EXPLAIN (ALL full scan vs. ref index lookup).

Q7_Window_CTE/: Partitioned student rankings using RANK() OVER (PARTITION BY CourseID ...) and multi-stage Common Table Expressions (WITH) calculating pass percentages.

How to Run (Sequential Execution):

USE dbms_lab;
SOURCE Lab2/Q1_DDL/Lab2_Q1_ddl.sql;
SOURCE Lab2/Q2_DML/Lab2_Q2_dml.sql;
-- Run Q3 through Q7 scripts sequentially after Q1 and Q2 are populated


🔹 Lab 3: Transactions, PL/SQL & Database Security (CO3)

Domain: Hospital Appointment System (Doctor, Patient, Appointment, Treatment, Prescription)

Objective: Enforce business rules, ACID transactions, procedural workflows, concurrency control, and role-based security on a fixed 5-table hospital schema.

Contents:

Q1_DDL/: Schema creation enforcing CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled')) and referential integrity.

Q2_Transactions/: Atomic booking workflow using START TRANSACTION, SAVEPOINT, intentional CHECK violation (ERROR 3819), ROLLBACK TO SAVEPOINT, and COMMIT.

Q3_Triggers/: BEFORE INSERT trigger (trg_no_double_booking) using SIGNAL SQLSTATE '45000' to prevent scheduling conflicts, and AFTER UPDATE trigger (trg_status_audit) logging changes to AppointmentLog.

Q4_Procedures/: Stored procedures RegisterPatient and EnterTreatment (atomically inserting into both Treatment and Prescription).

Q5_Cursors/: Stored procedure DoctorAppointmentSummary utilizing a CURSOR and CONTINUE HANDLER FOR NOT FOUND to iterate over patient appointments.

Q6_Locking_Deadlock/: Dual-session demonstration of InnoDB pessimistic row locking and circular-wait deadlock resolution (ERROR 1213).

Q7_RBAC_Security/: Creation of receptionist_role, doctor_role, and admin_role with least-privilege GRANT rules, plus parameterized PREPARE/EXECUTE statements preventing SQL injection.

How to Run:

USE dbms_lab;
SOURCE Lab3/Q1_DDL/Lab3_Q1_ddl.sql;
SOURCE Lab3/Q2_Transactions/Lab3_Q2_transactions.sql;
-- Note: Q6 requires two concurrent MySQL terminal sessions (Session A & Session B)


🔹 Lab 4: NoSQL Database Design & Operations (CO4)

Domain: Social Media Database (users, posts, comments, likes)

Objective: Design and operate a non-relational document store in MongoDB, progressing from schema referencing decisions to aggregation pipelines, index optimization, caching, cloud sharding, and ETL architecture.

Contents:

Q1_Schema_Design/: Collection creation and document referencing design (userId referenced rather than embedded to prevent update anomalies).

Q2_CRUD/: Bulk insertion (insertMany) of 6 users, 10 posts, 15 comments, and 20 likes, followed by find(), updateOne(), and deleteOne().

Q3_Aggregation/: Multi-stage pipelines using $group, $sort, $avg, $lookup, $unwind, and $project to compute engagement metrics and join author names.

Q4_Indexing/: Single-field (posts.userId) and compound (comments.{postId, createdAt}) indexes benchmarked with .explain("executionStats") (COLLSCAN vs. IXSCAN).

Q5_KeyValue_Design/: Redis-style caching schema (session:{userId}, feed:{userId}:page:{n}) contrasting $O(1)$ feed reads against ad-hoc analytics.

Q6_Atlas_Deployment/: Cloud architecture specification (M10 cluster tier, { userId: 1, _id: 1 } compound shard key, 3-member replica set).

Q7_ETL_Pipeline/: Batch ETL design moving raw JSON documents into a Data Lake (lake_posts_raw) and transforming them via Q3 pipelines into a Data Warehouse (warehouse_daily_engagement).

How to Run:

mongosh
use dbms_lab_nosql
load("Lab4/Q1_Schema_Design/Lab4_Q1_schema.js")
load("Lab4/Q2_CRUD/Lab4_Q2_crud.js")


⚠️ Submission & Safety Conventions

Sequential Dependencies: Within Labs 2, 3, and 4, Question 1 (Q1) establishes the mandatory baseline schema/collections. Do not alter table or collection structures in Q2–Q7.

File Naming: All scripts and diagrams follow the LabN_QM_description naming convention (e.g., Lab2_Q3_group_by_queries.sql).

Security: Database passwords, connection strings, and Atlas URIs are excluded from version control via .gitignore.
------------------------------------------------------------------------------------------------------------------