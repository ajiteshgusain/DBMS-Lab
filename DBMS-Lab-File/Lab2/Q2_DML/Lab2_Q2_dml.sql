USE college_db;

INSERT INTO Faculty VALUES
(1, 'Dr. Rao', 'CSE'),
(2, 'Dr. Iyer', 'CSE'),
(3, 'Dr. Mehta', 'ECE'),
(4, 'Dr. Singh', 'ECE');

INSERT INTO Student VALUES
(101, 'Aarav', 'CSE', 2, 'aarav@college.edu'),
(102, 'Diya', 'CSE', 2, 'diya@college.edu'),
(103, 'Kabir', 'ECE', 2, 'kabir@college.edu'),
(104, 'Meera', 'ECE', 2, 'meera@college.edu'),
(105, 'Sara', 'CSE', 3, 'sara@college.edu'),
(106, 'Aman', 'CSE', 3, 'aman@college.edu'),
(107, 'Nikhil', 'AIML', 2, 'nikhil@college.edu'),
(108, 'Rohan', 'AIML', 2, 'rohan@college.edu');

INSERT INTO Course VALUES
(201, 'DBMS', 1, 4),
(202, 'Operating Systems', 2, 4),
(203, 'Networks', 3, 3),
(204, 'AI', 4, 3),
(205, 'Compilers', 1, 3);

INSERT INTO Exam VALUES
(301, 101, 201, 78),
(302, 102, 201, 85),
(303, 105, 201, 81),
(304, 103, 201, 60),
(305, 105, 202, 92),
(306, 106, 202, 65),
(307, 104, 202, 55),
(308, 107, 203, 88),
(309, 103, 203, 74),
(310, 104, 203, 70),
(311, 101, 205, 90),
(312, 103, 204, 65);

-- (a) UPDATE one student's Branch
UPDATE Student SET Branch = 'AIML' WHERE StudentID = 101;

-- (b) DELETE one Exam record
DELETE FROM Exam WHERE ExamID = 312;

-- (c) Attempt invalid INSERT (Expected ERROR 1452 Foreign Key Constraint Fails)
-- INSERT INTO Exam VALUES (399, 999, 201, 90);
