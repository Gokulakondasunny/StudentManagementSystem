
import model.Student;
import service.StudentService;
import java.util.Scanner;

public class Main {

    // Admin login method
    public static boolean adminLogin(Scanner sc) {

        String correctUsername = "admin";
        String correctPassword = "admin123";

        int attempts = 3;

        while (attempts > 0) {

            System.out.println("\n===== ADMIN LOGIN =====");

            System.out.print("Enter Username: ");
            String username = sc.nextLine();

            System.out.print("Enter Password: ");
            String password = sc.nextLine();

            if (username.equals(correctUsername)
                    && password.equals(correctPassword)) {

                System.out.println("\nLogin successful!");
                return true;

            } else {

                attempts--;

                System.out.println("Invalid username or password!");
                System.out.println("Attempts remaining: " + attempts);
            }
        }

        System.out.println("\nToo many failed attempts!");
        System.out.println("Access denied.");

        return false;
    }

    // Method to get a valid integer
    public static int getValidInteger(
            Scanner sc, String message) {

        while (true) {

            System.out.print(message);

            if (sc.hasNextInt()) {
                int number = sc.nextInt();
                sc.nextLine();
                return number;

            } else {
                System.out.println("Please enter a valid number!");
                sc.nextLine();
            }
        }
    }

    // Method to get a valid age
    public static int getValidAge(Scanner sc) {

        while (true) {

            int age = getValidInteger(sc, "Enter Age: ");

            if (age >= 16 && age <= 100) {
                return age;
            } else {
                System.out.println(
                    "Age must be between 16 and 100!");
            }
        }
    }

    // Method to get a valid email
    public static String getValidEmail(Scanner sc) {

        while (true) {

            System.out.print("Enter Email: ");
            String email = sc.nextLine();

            if (email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {

                return email;

            } else {
                System.out.println(
                    "Invalid email! Please enter a valid email.");
            }
        }
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        // Check admin login before opening the menu
        if (!adminLogin(sc)) {
            sc.close();
            return;
        }

        StudentService service = new StudentService();

        while (true) {

            System.out.println(
                "\n===== STUDENT MANAGEMENT SYSTEM =====");

            System.out.println("1. Add Student");
            System.out.println("2. View Students");
            System.out.println("3. Search Student");
            System.out.println("4. Delete Student");
            System.out.println("5. Update Student");
            System.out.println("6. Exit");

            int choice = getValidInteger(
                sc, "Enter your choice: ");

            switch (choice) {

                case 1:

                    int id = getValidInteger(
                        sc, "Enter Student ID: ");

                    System.out.print("Enter Name: ");
                    String name = sc.nextLine();

                    int age = getValidAge(sc);

                    System.out.print("Enter Course: ");
                    String course = sc.nextLine();

                    String email = getValidEmail(sc);

                    Student student = new Student(
                        id, name, age, course, email);

                    service.addStudent(student);
                    break;

                case 2:

                    service.viewStudents();
                    break;

                case 3:

                    int searchId = getValidInteger(
                        sc, "Enter Student ID: ");

                    service.searchStudent(searchId);
                    break;

                case 4:

                    int deleteId = getValidInteger(
                        sc, "Enter Student ID: ");

                    service.deleteStudent(deleteId);
                    break;

                case 5:

                    int updateId = getValidInteger(
                        sc, "Enter Student ID to update: ");

                    System.out.print("Enter New Name: ");
                    String newName = sc.nextLine();

                    int newAge = getValidAge(sc);

                    System.out.print("Enter New Course: ");
                    String newCourse = sc.nextLine();

                    String newEmail = getValidEmail(sc);

                    service.updateStudent(
                        updateId, newName, newAge,
                        newCourse, newEmail);

                    break;

                case 6:

                    System.out.println("Thank you!");
                    sc.close();
                    return;

                default:

                    System.out.println(
                        "Invalid choice! Please choose 1 to 6.");
            }
        }
    }
}
