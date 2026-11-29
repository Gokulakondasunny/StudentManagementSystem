
-- =====================================================
-- STUDENT MANAGEMENT SYSTEM
-- Database: StudentDB
-- Database: Microsoft SQL Server
-- =====================================================

-- 1. CREATE DATABASE
IF DB_ID('StudentDB') IS NULL
BEGIN
    EXEC('CREATE DATABASE StudentDB');
END;
GO

USE StudentDB;
GO

-- 2. CREATE STUDENTS TABLE
IF OBJECT_ID('dbo.Students', 'U') IS NULL
BEGIN
    CREATE TABLE Students (
        StudentID INT PRIMARY KEY,
        Name VARCHAR(100),
        Age INT,
        Course VARCHAR(100),
        Email VARCHAR(100)
    );
END;
GOINSERT INTO Students
(StudentID, Name, Age, Course, Email)

-- 3. CREATE COURSES TABLE
IF OBJECT_ID('dbo.Courses', 'U') IS NULL
BEGIN
    CREATE TABLE Courses (
        CourseID INT PRIMARY KEY,
        CourseName VARCHAR(100),
        Duration VARCHAR(50)
    );
END;
GO

-- 4. INSERT SAMPLE STUDENT RECORDS
-- Existing Student IDs will not be inserted again.


SELECT V.StudentID, V.Name, V.Age, V.Course, V.Email
FROM (VALUES
    (101, 'Kiran', 20, 'Python', 'kiran@gmail.com'),
    (102, 'Sneha', 21, 'Python', 'sneha@gmail.com'),
    (105, 'Rahul', 23, 'Java', 'rahul@gmail.com'),
    (106, 'Test', 20, 'Java', 'test@gmail.com'),
    (108, 'TestUser', 22, 'Java', 'testuser@gmail.com'),
    (109, 'DuplicateTest', 22, 'Java', 'duplicate@gmail.com')
) AS V(StudentID, Name, Age, Course, Email)
WHERE NOT EXISTS (
    SELECT 1
    FROM Students S
    WHERE S.StudentID = V.StudentID
);
GO

-- 5. INSERT SAMPLE COURSE RECORDS

INSERT INTO Courses
(CourseID, CourseName, Duration)
SELECT V.CourseID, V.CourseName, V.Duration
FROM (VALUES
    (1, 'Java', '6 Months'),
    (2, 'Python', '4 Months'),
    (3, 'SQL', '4 Months'),
    (4, 'Java Full Stack', '8 Months')
) AS V(CourseID, CourseName, Duration)
WHERE NOT EXISTS (
    SELECT 1
    FROM Courses C
    WHERE C.CourseID = V.CourseID
);
GO

-- 6. ADD AGE CHECK CONSTRAINT

IF NOT EXISTS (
    SELECT 1
    FROM sys.check_constraints
    WHERE name = 'CK_Students_Age'
      AND parent_object_id = OBJECT_ID('dbo.Students')
)
BEGIN
    ALTER TABLE Students
    ADD CONSTRAINT CK_Students_Age
    CHECK (Age BETWEEN 16 AND 100);
END;
GO

-- 7. ADD EMAIL CHECK CONSTRAINT

IF NOT EXISTS (
    SELECT 1
    FROM sys.check_constraints
    WHERE name = 'CK_Students_Email'
      AND parent_object_id = OBJECT_ID('dbo.Students')
)
BEGIN
    ALTER TABLE Students
    ADD CONSTRAINT CK_Students_Email
    CHECK (Email LIKE '%_@_%._%');
END;
GO

-- 8. ADD UNIQUE EMAIL CONSTRAINT

IF NOT EXISTS (
    SELECT 1
    FROM sys.key_constraints
    WHERE name = 'UQ_Students_Email'
      AND parent_object_id = OBJECT_ID('dbo.Students')
)
BEGIN
    ALTER TABLE Students
    ADD CONSTRAINT UQ_Students_Email
    UNIQUE (Email);
END;
GO

-- =====================================================
-- 9. STUDENT STORED PROCEDURES
-- =====================================================

-- ADD STUDENT

CREATE OR ALTER PROCEDURE AddStudent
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

-- VIEW STUDENTS

CREATE OR ALTER PROCEDURE ViewStudents
AS
BEGIN
    SELECT * FROM Students;
END;
GO

-- SEARCH STUDENT

CREATE OR ALTER PROCEDURE SearchStudent
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM Students
    WHERE StudentID = @StudentID;
END;
GO

-- UPDATE STUDENT

CREATE OR ALTER PROCEDURE UpdateStudent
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

-- DELETE STUDENT

CREATE OR ALTER PROCEDURE DeleteStudent
    @StudentID INT
AS
BEGIN
    DELETE FROM Students
    WHERE StudentID = @StudentID;
END;
GO

-- =====================================================
-- 10. COURSE STORED PROCEDURES
-- =====================================================

-- ADD COURSE

CREATE OR ALTER PROCEDURE AddCourse
    @CourseID INT,
    @CourseName VARCHAR(100),
    @Duration VARCHAR(50)
AS
BEGIN
    INSERT INTO Courses
    (CourseID, CourseName, Duration)
    VALUES
    (@CourseID, @CourseName, @Duration);
END;
GO

-- VIEW COURSES

CREATE OR ALTER PROCEDURE ViewCourses
AS
BEGIN
    SELECT * FROM Courses;
END;
GO

-- UPDATE COURSE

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

-- DELETE COURSE

CREATE OR ALTER PROCEDURE DeleteCourse
    @CourseID INT
AS
BEGIN
    DELETE FROM Courses
    WHERE CourseID = @CourseID;
END;
GO

-- =====================================================
-- 11. CREATE SQL VIEWS
-- =====================================================

-- STUDENT DETAILS VIEW

CREATE OR ALTER VIEW StudentDetails
AS
SELECT
    StudentID,
    Name,
    Age,
    Course,
    Email
FROM Students;
GO

-- STUDENT COURSE REPORT VIEW

CREATE OR ALTER VIEW StudentCourseReport
AS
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

-- COURSE STATISTICS VIEW

CREATE OR ALTER VIEW CourseStatistics
AS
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

-- =====================================================
-- 12. REPORT QUERIES
-- =====================================================

-- DISPLAY ALL STUDENTS

SELECT * FROM Students;
GO

-- DISPLAY ALL COURSES

SELECT * FROM Courses;
GO

-- STUDENTS GROUPED BY COURSE

SELECT
    Course,
    COUNT(*) AS TotalStudents
FROM Students
GROUP BY Course;
GO

-- STUDENTS SORTED BY AGE

SELECT *
FROM Students
ORDER BY Age DESC;
GO

-- INNER JOIN

SELECT
    S.StudentID,
    S.Name,
    S.Course,
    C.Duration
FROM Students S
INNER JOIN Courses C
ON S.Course = C.CourseName;
GO

-- LEFT JOIN

SELECT
    S.Name,
    S.Course,
    C.Duration
FROM Students S
LEFT JOIN Courses C
ON S.Course = C.CourseName;
GO

-- RIGHT JOIN

SELECT
    S.Name,
    S.Course,
    C.CourseName,
    C.Duration
FROM Students S
RIGHT JOIN Courses C
ON S.Course = C.CourseName;
GO

-- FULL OUTER JOIN

SELECT
    S.Name,
    S.Course,
    C.CourseName,
    C.Duration
FROM Students S
FULL OUTER JOIN Courses C
ON S.Course = C.CourseName;
GO

-- DISPLAY STUDENT COURSE REPORT

SELECT * FROM StudentCourseReport;
GO

-- DISPLAY COURSE STATISTICS

SELECT * FROM CourseStatistics;
GO

-- =====================================================
-- END OF STUDENT MANAGEMENT SYSTEM SQL PROJECT
-- =====================================================
USE StudentDB;
GO

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM CourseStatistics;
