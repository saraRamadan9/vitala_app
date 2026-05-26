import 'package:flutter/material.dart';

class AuthViewModel {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String? userRole;

  void setRole(String role) {
    userRole = role;
  }

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden = !isConfirmPasswordHidden;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your email";
    }

    if (!value.contains("@") || !value.contains(".")) {
      return "Enter a valid email";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your password";
    }

    if (value.length < 7) {
      return "Password must be at least 7 characters";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm your password";
    }

    if (value != passwordController.text) {
      return "Passwords do not match";
    }

    return null;
  }

  Future<bool> register() async {
    if (formKey.currentState!.validate()) {
      debugPrint("REGISTER SUCCESS");
      debugPrint("ROLE: ${userRole ?? 'NOT SET'}");
      return true;
    }
    return false;
  }

  Future<bool> login() async {
    if (formKey.currentState!.validate()) {
      debugPrint("LOGIN SUCCESS");
      debugPrint("ROLE: ${userRole ?? 'NOT SET'}");
      return true;
    }
    return false;
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}