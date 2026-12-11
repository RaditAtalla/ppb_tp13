import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection('users');

  Future<void> addUser(String name, String bio) {
    return users.add({'name': name, 'bio': bio});
  }

  Stream<QuerySnapshot> getUsers() {
    return users.snapshots();
  }
}