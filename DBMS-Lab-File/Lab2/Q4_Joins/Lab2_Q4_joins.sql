USE college_db;
-- (a) INNER JOIN
SELECT e.ExamID, s.Name, c.CourseName, e.Marks
FROM Exam e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Course c ON e.CourseID = c.CourseID;

-- (b) LEFT JOIN
SELECT s.StudentID, s.Name, e.CourseID, e.Marks
FROM Student s
LEFT JOIN Exam e ON s.StudentID = e.StudentID;

-- (c) RIGHT JOIN
SELECT c.CourseID, c.CourseName, e.StudentID, e.Marks
FROM Exam e
RIGHT JOIN Course c ON e.CourseID = c.CourseID;

-- (d) SELF JOIN on Faculty
SELECT f1.Name AS Faculty1, f2.Name AS Faculty2, f1.Department
FROM Faculty f1
JOIN Faculty f2 ON f1.Department = f2.Department AND f1.FacultyID < f2.FacultyID;
