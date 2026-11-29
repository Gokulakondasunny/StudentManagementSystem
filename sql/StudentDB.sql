 
-- 1. Create Database
CREATE DATABASE StudentDB;
GO

-- 2. Select Database
USE StudentDB;
GO

-- 3. Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Course VARCHAR(100),
    Email VARCHAR(100)
);
GO

-- 4. Insert Student Records
INSERT INTO Students
(StudentID, Name, Age, Course, Email)
VALUES
(101, 'Kiran', 20, 'Java', 'kiran@gmail.com'),
(102, 'Sneha', 21, 'Python', 'sneha@gmail.com'),
(103, 'Arun', 22, 'SQL', 'arun@gmail.com');
GO

-- 5. Display All Students
SELECT * FROM Students;
GO

-- 6. Search Student
SELECT * FROM Students
WHERE StudentID = 101;
GO

-- 7. Count Students by Course
SELECT Course, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Course;
GO

-- 8. Sort Students by Age
SELECT * FROM Students
ORDER BY Age DESC;
GO

USE StudentDB;
GO

CREATE PROCEDURE AddStudent
    @StudentID INT,
    @Name VARCHAR(100),
    @Age INT,
    @Course VARCHAR(100),
    @Email VARCHAR(100)
AS
BEGIN
    INSERT INTO Students
    (StudentID, Name, Age, Course, Email)
    VALUES
    (@StudentID, @Name, @Age, @Course, @Email);
END;
GO



-- Stored Procedure to View All Students

USE StudentDB;
GO

CREATE PROCEDURE ViewStudents
AS
BEGIN
    SELECT * FROM Students;
END;
GO

EXEC ViewStudents;


-- Stored Procedure to Search Student by ID

USE StudentDB;
GO

CREATE PROCEDURE SearchStudent
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM Students
    WHERE StudentID = @StudentID;
END;
GO

EXEC SearchStudent @StudentID = 101;


-- Stored Procedure to Update Student

USE StudentDB;
GO

CREATE PROCEDURE UpdateStudent
    @StudentID INT,
    @Name VARCHAR(100),
    @Age INT,
    @Course VARCHAR(100),
    @Email VARCHAR(100)
AS
BEGIN
    UPDATE Students
    SET
        Name = @Name,
        Age = @Age,
        Course = @Course,
        Email = @Email
    WHERE StudentID = @StudentID;
END;
GO

EXEC UpdateStudent
    @StudentID = 101,
    @Name = 'Kiran',
    @Age = 20,
    @Course = 'Python',
    @Email = 'kiran@gmail.com';

	EXEC SearchStudent @StudentID = 101;

	
-- Stored Procedure to Delete Student

USE StudentDB;
GO

CREATE PROCEDURE DeleteStudent
    @StudentID INT
AS
BEGIN
    DELETE FROM Students
    WHERE StudentID = @StudentID;
END;
GO

EXEC DeleteStudent @StudentID = 103;

EXEC ViewStudents;

SELECT *
FROM Students
WHERE StudentID = 103;

EXEC ViewStudents;

USE StudentDB;
GO

CREATE OR ALTER PROCEDURE DeleteStudent
    @StudentID INT
AS
BEGIN
    DELETE FROM Students
    WHERE StudentID = @StudentID;
END;
GO

EXEC DeleteStudent @StudentID = 103;
EXEC ViewStudents;

EXEC AddStudent
    @StudentID = 105,
    @Name = 'Rahul',
    @Age = 23,
    @Course = 'Java',
    @Email = 'rahul@gmail.com';

	EXEC ViewStudents;

	USE StudentDB;
GO

ALTER TABLE Students
ADD CONSTRAINT CK_Students_Age
CHECK (Age BETWEEN 16 AND 100);
GO

EXEC AddStudent
    @StudentID = 106,
    @Name = 'Test',
    @Age = 15,
    @Course = 'Java',
    @Email = 'test@gmail.com';

	CHECK (Age BETWEEN 16 AND 100)

	EXEC AddStudent
    @StudentID = 106,
    @Name = 'Test',
    @Age = 20,
    @Course = 'Java',
    @Email = 'test@gmail.com';

	EXEC ViewStudents;

	USE StudentDB;
GO

ALTER TABLE Students
ADD CONSTRAINT CK_Students_Email
CHECK (Email LIKE '%_@_%._%');
GO

EXEC AddStudent
    @StudentID = 107,
    @Name = 'TestUser',
    @Age = 22,
    @Course = 'Java',
    @Email = 'invalidemail';

	EXEC AddStudent
    @StudentID = 108,
    @Name = 'TestUser',
    @Age = 22,
    @Course = 'Java',
    @Email = 'testuser@gmail.com';

	SELECT * FROM Students;

	USE StudentDB;
GO

SELECT Email, COUNT(*) AS Total
FROM Students
GROUP BY Email
HAVING COUNT(*) > 1;

ALTER TABLE Students
ADD CONSTRAINT UQ_Students_Email
UNIQUE (Email);
GO

EXEC AddStudent
    @StudentID = 109,
    @Name = 'DuplicateTest',
    @Age = 22,
    @Course = 'Java',
    @Email = 'kiran@gmail.com';

USE StudentDB;
GO

SELECT name
FROM sys.key_constraints
WHERE name = 'UQ_Students_Email';

SELECT Email, COUNT(*) AS Total
FROM Students
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT *
FROM Students
WHERE Email = 'kiran@gmail.com';

SELECT
    name,
    type_desc
FROM sys.key_constraints
WHERE parent_object_id = OBJECT_ID('dbo.Students');

EXEC sp_helpindex 'Students';

SELECT Email, COUNT(*) AS Total
FROM Students
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT *
FROM Students
WHERE Email = 'kiran@gmail.com';

USE StudentDB;
GO

UPDATE Students
SET Email = 'duplicate@gmail.com'
WHERE StudentID = 109;
GO

SELECT * FROM Students;

ALTER TABLE Students
ADD CONSTRAINT UQ_Students_Email
UNIQUE (Email);
GO

USE StudentDB;
GO

SELECT Email, COUNT(*) AS Total
FROM Students
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT *
FROM Students
WHERE Email = 'kiran@gmail.com';

UPDATE Students
SET Email = 'duplicate@gmail.com'
WHERE StudentID = 109;
GO

ALTER TABLE Students
ADD CONSTRAINT UQ_Students_Email
UNIQUE (Email);
GO

EXEC AddStudent
    @StudentID = 110,
    @Name = 'DuplicateTest2',
    @Age = 22,
    @Course = 'Java',
    @Email = 'kiran@gmail.com';

	CREATE VIEW StudentDetails AS
SELECT
    StudentID,
    Name,
    Age,
    Course,
    Email
FROM Students;
GO

SELECT * FROM StudentDetails;

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Duration VARCHAR(50)
);
GO

INSERT INTO Courses (CourseID, CourseName, Duration)
VALUES
(1, 'Java', '6 Months'),
(2, 'Python', '4 Months'),
(3, 'SQL', '3 Months');
GO

SELECT * FROM Courses;

SELECT
    Students.StudentID,
    Students.Name,
    Students.Age,
    Students.Course,
    Courses.Duration
FROM Students
INNER JOIN Courses
ON Students.Course = Courses.CourseName;

SELECT
    Students.StudentID,
    Students.Name,
    Students.Course,
    Courses.Duration
FROM Students
LEFT JOIN Courses
ON Students.Course = Courses.CourseName;

SELECT *
FROM Students
LEFT JOIN Courses
ON Students.Course = Courses.CourseName;

SELECT
    Students.Name,
    Students.Course,
    Courses.CourseID,
    Courses.Duration
FROM Students
RIGHT JOIN Courses
ON Students.Course = Courses.CourseName;

SELECT
    Students.Name,
    Students.Course,
    Courses.CourseID,
    Courses.CourseName,
    Courses.Duration
FROM Students
FULL OUTER JOIN Courses
ON Students.Course = Courses.CourseName;

CREATE VIEW StudentCourseReport AS
SELECT
    S.StudentID,
    S.Name,
    S.Age,
    S.Email,
    C.CourseID,
    C.CourseName,
    C.Duration
FROM Students S
INNER JOIN Courses C
ON S.Course = C.CourseName;
GO

SELECT * FROM StudentCourseReport;

CREATE OR ALTER PROCEDURE AddCourse
    @CourseID INT,
    @CourseName VARCHAR(100),
    @Duration VARCHAR(50)
AS
BEGIN
    INSERT INTO Courses (CourseID, CourseName, Duration)
    VALUES (@CourseID, @CourseName, @Duration);
END;
GO

EXEC AddCourse
    @CourseID = 4,
    @CourseName = 'Java Full Stack',
    @Duration = '8 Months';
	SELECT * FROM Courses;

CREATE OR ALTER PROCEDURE ViewCourses
AS
BEGIN
    SELECT * FROM Courses;
END;
GO

EXEC ViewCourses;

CREATE OR ALTER PROCEDURE UpdateCourse
    @CourseID INT,
    @CourseName VARCHAR(100),
    @Duration VARCHAR(50)
AS
BEGIN
    UPDATE Courses
    SET
        CourseName = @CourseName,
        Duration = @Duration
    WHERE CourseID = @CourseID;
END;
GO

EXEC UpdateCourse
    @CourseID = 3,
    @CourseName = 'SQL',
    @Duration = '4 Months';

	CREATE OR ALTER PROCEDURE DeleteCourse
    @CourseID INT
AS
BEGIN
    DELETE FROM Courses
    WHERE CourseID = @CourseID;
END;
GO

CREATE OR ALTER PROCEDURE DeleteCourse
    @CourseID INT
AS
BEGIN
    DELETE FROM Courses
    WHERE CourseID = @CourseID;
END;
GO
CREATE VIEW CourseStatistics AS
SELECT

    C.CourseID,
    C.CourseName,
    C.Duration,
    COUNT(S.StudentID) AS TotalStudents
FROM Courses C
LEFT JOIN Students S
ON C.CourseName = S.Course
GROUP BY
    C.CourseID,
    C.CourseName,
    C.Duration;
GO

SELECT * FROM CourseStatistics;
