USE college_db;
-- (a) Students from a specific Branch
SELECT * FROM Student WHERE Branch = 'CSE';
-- (b) Exam records sorted by Marks descending
SELECT * FROM Exam ORDER BY Marks DESC;
-- (c) Average Marks per CourseID
SELECT CourseID, ROUND(AVG(Marks), 2) AS AvgMarks FROM Exam GROUP BY CourseID;
-- (d) Highest Marks per CourseID
SELECT CourseID, MAX(Marks) AS TopMarks FROM Exam GROUP BY CourseID;
