-- Students
INSERT INTO Students VALUES (1, 'Ali', 20);
INSERT INTO Students VALUES (2, 'Sara', 21);
INSERT INTO Students VALUES (3, 'Omar', 22);

-- Classes
INSERT INTO Classes VALUES (1, 'Math');
INSERT INTO Classes VALUES (2, 'English');

-- Grades
INSERT INTO Grades VALUES (1, 1, 'Math', 90);
INSERT INTO Grades VALUES (2, 1, 'English', 85);
INSERT INTO Grades VALUES (3, 2, 'Math', 95);
INSERT INTO Grades VALUES (4, 2, 'English', 80);
INSERT INTO Grades VALUES (5, 3, 'Math', 70);
INSERT INTO Grades VALUES (6, 3, 'English', 75);



-- JOIN
SELECT s.Name, g.Subject, g.Score
FROM Students s
JOIN Grades g ON s.Id = g.StudentId;

-- Aggregate functions
SELECT StudentId, AVG(Score) AS AvgScore
FROM Grades
GROUP BY StudentId;

-- ORDER BY
SELECT Name, Age FROM Students ORDER BY Age DESC;

-- SELECT TOP
SELECT TOP 2 Name, Age FROM Students ORDER BY Age DESC;

CREATE VIEW StudentAverage AS
SELECT s.Id, s.Name, AVG(g.Score) AS AvgScore
FROM Students s
JOIN Grades g ON s.Id = g.StudentId
GROUP BY s.Id, s.Name;

