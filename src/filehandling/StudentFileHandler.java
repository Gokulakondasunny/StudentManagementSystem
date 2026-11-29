
package filehandling;

import model.Student;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class StudentFileHandler {

    // Save student records into a file
    public void saveStudents(List<Student> students) {

        try {
            File file = new File("data/students.txt");

            // Create data folder if it does not exist
            file.getParentFile().mkdirs();

            BufferedWriter writer =
                new BufferedWriter(new FileWriter(file));

            for (Student student : students) {

                String record =
                    student.getStudentId() + "," +
                    student.getName() + "," +
                    student.getAge() + "," +
                    student.getCourse() + "," +
                    student.getEmail();

                writer.write(record);
                writer.newLine();
            }

            writer.close();

            System.out.println("Student records saved successfully!");

        } catch (IOException e) {
            System.out.println("Error saving records: " + e.getMessage());
        }
    }

    // Load student records from a file
    public ArrayList<Student> loadStudents() {

        ArrayList<Student> students = new ArrayList<>();

        File file = new File("data/students.txt");

        if (!file.exists()) {
            return students;
        }

        try {
            BufferedReader reader =
                new BufferedReader(new FileReader(file));

            String line;

            while ((line = reader.readLine()) != null) {

                String[] data = line.split(",", -1);

                if (data.length == 5) {

                    int id = Integer.parseInt(data[0]);
                    String name = data[1];
                    int age = Integer.parseInt(data[2]);
                    String course = data[3];
                    String email = data[4];

                    Student student = new Student(
                        id, name, age, course, email
                    );

                    students.add(student);
                }
            }

            reader.close();

        } catch (IOException | NumberFormatException e) {
            System.out.println("Error loading records: " + e.getMessage());
        }

        return students;
    }
}
