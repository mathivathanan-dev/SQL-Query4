
CREATE DATABASE StudentIndexDB;
GO

USE StudentIndexDB;
GO

CREATE TABLE CollegeStudents
(
    StudentId INT,
    StudentName VARCHAR(50),
    Department VARCHAR(50),
    Age INT
);
GO

INSERT INTO CollegeStudents VALUES
(101, 'Arun', 'CSE', 21),
(102, 'Bala', 'ECE', 22),
(103, 'Kumar', 'IT', 20),
(104, 'Pooja', 'CSE', 21),
(105, 'Anu', 'EEE', 20),
(106, 'Priya', 'IT', 22),
(107, 'Ravi', 'ECE', 23),
(108, 'Divya', 'CSE', 21),
(109, 'Mani', 'EEE', 20),
(110, 'Anu', 'EEE', 20);
GO

CREATE CLUSTERED INDEX IX_Student_StudentId
ON CollegeStudents(StudentId);
GO

SELECT * FROM CollegeStudents
WHERE StudentId = 105;
GO

CREATE NONCLUSTERED INDEX IX_Student_Name
ON CollegeStudents(StudentName);
GO

SELECT * FROM CollegeStudents
WHERE StudentName = 'Anu';
GO

DROP INDEX IX_Student_Name
ON CollegeStudents;
GO

DROP INDEX IX_Student_StudentId
ON CollegeStudents;
GO

SELECT * FROM CollegeStudents;
GO
