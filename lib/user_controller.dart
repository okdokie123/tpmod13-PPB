import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  // Referensi ke collection "users" di Firestore
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // READ (real-time): ambil semua data users dalam bentuk Stream
  Stream<QuerySnapshot> streamUsers() {
    return users.orderBy('createdAt', descending: false).snapshots();
  }

  // CREATE: tambah data user baru ke database
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}