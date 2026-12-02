USE college_db;
-- Rewrite Q4(a) using subquery
SELECT ExamID, Marks,
       (SELECT Name FROM Student WHERE StudentID = Exam.StudentID) AS StudentName,
       (SELECT CourseName FROM Course WHERE CourseID = Exam.CourseID) AS CourseName
FROM Exam;

-- Rewrite Q4(b) missing-exam check using NOT IN
SELECT * FROM Student
WHERE StudentID NOT IN (SELECT StudentID FROM Exam WHERE StudentID IS NOT NULL);

-- UNION
SELECT StudentID FROM Exam WHERE Marks >= 85
UNION
SELECT StudentID FROM Exam WHERE CourseID = 201;

-- INTERSECT (MySQL 8.0.31+)
SELECT StudentID FROM Exam WHERE Marks >= 85
INTERSECT
SELECT StudentID FROM Exam WHERE CourseID = 201;

-- EXCEPT (MySQL 8.0.31+)
SELECT StudentID FROM Student
EXCEPT
SELECT StudentID FROM Exam;
