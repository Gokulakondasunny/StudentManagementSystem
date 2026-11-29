

package service;

import model.Student;
import filehandling.StudentFileHandler;
import java.util.ArrayList;
import java.util.Iterator;

public class StudentService {

    private ArrayList<Student> students;
    private StudentFileHandler fileHandler;

    // Constructor
    public StudentService() {
        fileHandler = new StudentFileHandler();
        students = fileHandler.loadStudents();
    }

    
public void addStudent(Student student) {

    // Check whether the ID already exists
    for (Student existingStudent : students) {

        if (existingStudent.getStudentId()
                == student.getStudentId()) {

            System.out.println("Error: Student ID already exists!");
            return;
        }
    }

    // Add student if ID is unique
    students.add(student);

    fileHandler.saveStudents(students);

    System.out.println("Student added successfully!");
}


    // View students
    public void viewStudents() {

        if (students.isEmpty()) {
            System.out.println("No student records found.");
            return;
        }

        for (Student student : students) {
            System.out.println("--------------------");
            System.out.println(student);
        }
    }

    // Search student
    public void searchStudent(int id) {

        for (Student student : students) {

            if (student.getStudentId() == id) {
                System.out.println("Student found:");
                System.out.println(student);
                return;
            }
        }

        System.out.println("Student not found.");
    }

    // Delete student
    public void deleteStudent(int id) {

        Iterator<Student> iterator = students.iterator();

        while (iterator.hasNext()) {

            Student student = iterator.next();

            if (student.getStudentId() == id) {
                iterator.remove();
                fileHandler.saveStudents(students);

                System.out.println("Student deleted successfully!");
                return;
            }
        }

        System.out.println("Student not found.");
    }

    // Update student
    public void updateStudent(int id, String name, int age,
                              String course, String email) {

        for (Student student : students) {

            if (student.getStudentId() == id) {

                student.setName(name);
                student.setAge(age);
                student.setCourse(course);
                student.setEmail(email);

                fileHandler.saveStudents(students);

                System.out.println("Student updated successfully!");
                return;
            }
        }

        System.out.println("Student not found.");
    }

}
