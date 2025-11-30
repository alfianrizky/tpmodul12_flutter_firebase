// lib/user_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Stream<QuerySnapshot> streamUsers() {
    return users.snapshots();
  }

  Future<void> createUsers(String name, int age) {
    return users.add({
      'name': name,
      'age': age,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
