# Student Management System

## Project Description
A console-based Student Management System developed using Java. This application helps an administrator manage student records efficiently.

## Technologies Used
- Java 25
- Microsoft SQL Server
- SQL Server Management Studio 19
- Java File Handling

## Features
- Admin Login
- Add Student
- View All Students
- Search Student
- Update Student Details
- Delete Student
- Input Validation
- Save student records in a text file

## Project Structure
- `src` – Java source code
- `sql` – SQL scripts
- `data` – Student records
- `Documentation` – Project report
- `Screenshots` – Project screenshots

## How to Run the Project

### Compile
```cmd
javac -d bin src\Main.java src\model\Student.java src\service\StudentService.java src\filehandling\StudentFileHandler.java
```

### Run
```cmd
java -cp bin Main
```

## Database
Database Name: `StudentDB`

Tables:
- Students
- Courses

**Note:** The Java application uses file handling for student records. SQL Server is a separate database component demonstrated through SQL scripts.

## Author
Gokulakonda Sunny
