import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vitala_app/features/auth/presentation/data/auth_service.dart';
import 'package:vitala_app/features/auth/presentation/data/firestore_service.dart';

class AuthViewModel extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String? userRole;

  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  bool isLoading = false;
  String? errorMessage;

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  // ================= UI =================
  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden = !isConfirmPasswordHidden;
    notifyListeners();
  }

  void setRole(String role) {
    userRole = role;
    notifyListeners();
  }

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }

  // ================= VALIDATION =================
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Enter your email";
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Enter your password";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value != passwordController.text) {
      return "Passwords do not match";
    }
    return null;
  }

  // ================= REGISTER =================
  Future<bool> register() async {
    if (!formKey.currentState!.validate()) return false;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userCredential = await _authService.register(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final uid = userCredential.user!.uid;

      await _firestoreService.createUser(
        uid: uid,
        data: {
          "email": emailController.text.trim(),
          "role": userRole ?? "Patient",
          "createdAt": FieldValue.serverTimestamp(),
          "authProvider": "email",

          // ================= REWARDS =================
          "rewardPoints": 0,
          "badge": "Bronze",

          // ================= PROFILE =================
          "displayName": "",
          "phoneNumber": "",
          "profileImage": "",

          // ================= WALLET =================
          "walletBalance": 0,

          // ================= STATUS =================
          "isActive": true,
        },
      );

      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ================= LOGIN =================
  Future<String?> login() async {
    if (!formKey.currentState!.validate()) return null;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userCredential = await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final uid = userCredential.user!.uid;
      final doc = await _firestoreService.getUser(uid);

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        return data['role'] ?? 'Patient';
      }

      return 'Patient';
    } catch (e) {
      errorMessage = e.toString();
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ================= GOOGLE SIGN IN =================
  Future<String?> signInWithGoogle() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final userCredential = await _authService.signInWithGoogle();
      if (userCredential == null) return null;

      final uid = userCredential.user!.uid;
      final doc = await _firestoreService.getUser(uid);

      if (!doc.exists) {
        await _firestoreService.createUser(
          uid: uid,
          data: {
            "email": userCredential.user!.email,
            "role": "Patient",
            "createdAt": FieldValue.serverTimestamp(),
            "authProvider": "google",

            // ================= REWARDS =================
            "rewardPoints": 0,
            "badge": "Bronze",

            // ================= PROFILE =================
            "displayName": userCredential.user!.displayName ?? "",
            "phoneNumber": "",
            "profileImage": "",

            // ================= WALLET =================
            "walletBalance": 0,

            // ================= STATUS =================
            "isActive": true,
          },
        );
      }

      final userDoc = await _firestoreService.getUser(uid);
      final data = userDoc.data() as Map<String, dynamic>;

      return data['role'] ?? 'Patient';
    } catch (e) {
      errorMessage = e.toString();
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ================= DISPOSE =================
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}