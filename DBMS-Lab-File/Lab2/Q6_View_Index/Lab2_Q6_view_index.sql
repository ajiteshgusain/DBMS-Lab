USE college_db;
CREATE OR REPLACE VIEW CourseAverages AS
SELECT CourseID, ROUND(AVG(Marks), 2) AS AvgMarks
FROM Exam GROUP BY CourseID;

SELECT * FROM CourseAverages;

EXPLAIN SELECT * FROM Exam WHERE CourseID = 201;
CREATE INDEX idx_exam_courseid ON Exam(CourseID);
EXPLAIN SELECT * FROM Exam WHERE CourseID = 201;
