import 'package:firebase_auth/firebase_auth.dart';

class AuthStateService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;
}