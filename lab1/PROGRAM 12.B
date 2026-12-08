import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Scanner;

class Student {
    private String usn;
    private String name;
    private String branch;
    private double cgpa;

    public Student(String usn, String name, String branch, double cgpa) {
        this.usn = usn;
        this.name = name;
        this.branch = branch;
        this.cgpa = cgpa;
    }

    public String getUsn() {
        return usn;
    }

    @Override
    public String toString() {
        return String.format("USN: %-12s | Name: %-18s | Branch: %-6s | CGPA: %.2f", 
                             usn, name, branch, cgpa);
    }
}

public class PlacementRegistrationSystem {
    private ArrayList<Student> studentList;
    private HashMap<String, Student> studentMap;

    public PlacementRegistrationSystem() {
        studentList = new ArrayList<>();
        studentMap = new HashMap<>();
    }

    public void registerStudent(String usn, String name, String branch, double cgpa) {
        if (studentMap.containsKey(usn)) {
            System.out.println("Error: Student with USN '" + usn + "' is already registered.");
            return;
        }
        Student newStudent = new Student(usn, name, branch, cgpa);
        studentList.add(newStudent);
        studentMap.put(usn, newStudent);
        System.out.println("Success: Student '" + name + "' registered successfully.");
    }
    public void searchByUSN(String usn) {
        Student student = studentMap.get(usn);
        if (student != null) {
            System.out.println("Record Found -> " + student);
        } else {
            System.out.println("Not Found: No student found with USN '" + usn + "'.");
        }
    }
    public void removeStudent(String usn) {
        Student removedStudent = studentMap.remove(usn);
        if (removedStudent != null) {
            studentList.remove(removedStudent);
            System.out.println("Success: Record for USN '" + usn + "' has been removed.");
        } else {
            System.out.println("Not Found: Cannot remove. No student found with USN '" + usn + "'.");
        }
    }

    public void displayAllStudents() {
        if (studentList.isEmpty()) {
            System.out.println("No students are currently registered for placement.");
            return;
        }
        System.out.println("\n--- Registered Students for Placement ---");
        Iterator<Student> iterator = studentList.iterator();
        while (iterator.hasNext()) {
            System.out.println(iterator.next());
        }
        System.out.println("-----------------------------------------");
    }

    public static void main(String[] args) {
        PlacementRegistrationSystem system = new PlacementRegistrationSystem();
        Scanner scanner = new Scanner(System.in);
        int choice;

        do {
            System.out.println("\n=== College Placement Registration Menu ===");
            System.out.println("1. Register Student");
            System.out.println("2. Search Student by USN");
            System.out.println("3. Remove Student Record");
            System.out.println("4. Display All Registered Students");
            System.out.println("5. Exit");
            System.out.print("Enter your choice: ");
            choice = scanner.nextInt();
            scanner.nextLine(); // Consume newline

            switch (choice) {
                case 1:
                    System.out.print("Enter USN: ");
                    String usn = scanner.nextLine().toUpperCase();
                    System.out.print("Enter Name: ");
                    String name = scanner.nextLine();
                    System.out.print("Enter Branch: ");
                    String branch = scanner.nextLine().toUpperCase();
                    System.out.print("Enter CGPA: ");
                    double cgpa = scanner.nextDouble();
                    system.registerStudent(usn, name, branch, cgpa);
                    break;
                case 2:
                    System.out.print("Enter USN to search: ");
                    system.searchByUSN(scanner.nextLine().toUpperCase());
                    break;
                case 3:
                    System.out.print("Enter USN to remove: ");
                    system.removeStudent(scanner.nextLine().toUpperCase());
                    break;
                case 4:
                    system.displayAllStudents();
                    break;
                case 5:
                    System.out.println("Exiting Placement Registration System.");
                    break;
                default:
                    System.out.println("Invalid choice. Please try again.");
            }
        } while (choice != 5);

        scanner.close();
    }
}
