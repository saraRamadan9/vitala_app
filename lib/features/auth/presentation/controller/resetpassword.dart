import 'package:flutter/material.dart';

class ResetPasswordViewModel {
  final formKey = GlobalKey<FormState>();

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden = !isConfirmPasswordHidden;
  }

  
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Enter your password";
    if (value.length < 7) return "Password must be at least 7 characters";
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return "Confirm your password";
    if (value != passwordController.text) return "Passwords do not match";
    return null;
  }

  // RESET PASSWORD
  Future<bool> resetPassword() async {
    if (formKey.currentState!.validate()) {
      debugPrint("RESET PASSWORD SUCCESS");
      return true;
    }
    return false;
  }

  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}