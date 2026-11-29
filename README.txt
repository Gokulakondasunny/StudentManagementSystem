# STUDENT MANAGEMENT SYSTEM

## Project Description
A console-based Student Management System developed using Java. It allows an administrator to manage student records.

## Technologies Used
- Java 25
- SQL Server
- SQL Server Management Studio 19
- File Handling

## Features
1. Admin Login
2. Add Student
3. View Students
4. Search Student
5. Update Student
6. Delete Student
7. Input Validation
8. Save student records in a text file

## How to Run the Project

1. Open Command Prompt.
2. Navigate to the project folder.
3. Compile the Java files:

javac -d bin src\Main.java src\model\Student.java src\service\StudentService.java src\filehandling\StudentFileHandler.java

4. Run the application:

java -cp bin Main

## Login Details
Username: admin
Password: admin123

## Database
Database Name: StudentDB

SQL Server tables:
- Students
- Courses

See the sql folder for SQL scripts.

## Author
Student Projects