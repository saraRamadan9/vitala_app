import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> createUser({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return _db.collection('users').doc(uid).set(data);
  }

  Future<DocumentSnapshot> getUser(String uid) {
    return _db.collection('users').doc(uid).get();
  }

  Future<void> updateUser({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return _db.collection('users').doc(uid).update(data);
  }
}