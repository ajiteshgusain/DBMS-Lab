USE college_db;
-- Window Function: Rank students within each course
SELECT StudentID, CourseID, Marks,
       RANK() OVER (PARTITION BY CourseID ORDER BY Marks DESC) AS CourseRank
FROM Exam;

-- Multi-stage CTE Report
WITH CourseTotals AS (
    SELECT CourseID, COUNT(*) AS TotalStudents FROM Exam GROUP BY CourseID
),
CourseAvg AS (
    SELECT CourseID, AVG(Marks) AS AvgMarks FROM Exam GROUP BY CourseID
),
AboveAvg AS (
    SELECT e.CourseID, COUNT(*) AS AboveAvgCount
    FROM Exam e
    JOIN CourseAvg a ON e.CourseID = a.CourseID
    WHERE e.Marks > a.AvgMarks
    GROUP BY e.CourseID
),
PassStats AS (
    SELECT CourseID,
           SUM(CASE WHEN Marks >= 40 THEN 1 ELSE 0 END) AS Passed,
           COUNT(*) AS Total
    FROM Exam GROUP BY CourseID
)
SELECT t.CourseID,
       t.TotalStudents,
       COALESCE(a.AboveAvgCount, 0) AS AboveAvgCount,
       ROUND(p.Passed * 100.0 / p.Total, 2) AS PassPercentage
FROM CourseTotals t
LEFT JOIN AboveAvg a ON t.CourseID = a.CourseID
JOIN PassStats p ON t.CourseID = p.CourseID;
