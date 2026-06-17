import 'package:firebase_database/firebase_database.dart';
import 'student.dart';

class FirebaseDB {
  final DatabaseReference students = FirebaseDatabase.instance.ref('students');

  Future<void> addStudent(Student student) async {
    await students.push().set(student.toMap());
  }

  Stream<DatabaseEvent> getStudents() {
    return students.onValue;
  }

  Future<void> deleteStudent(String id) async {
    await students.child(id).remove();
  }
}
