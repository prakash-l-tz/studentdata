import '../models/student.dart';

class StudentService {
  static List<Student> students = [];

  static void addStudent(Student student) {
    students.add(student);
  }

  static void deleteStudent(int index) {
    students.removeAt(index);
  }
}