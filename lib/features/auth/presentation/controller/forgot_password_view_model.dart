import 'package:flutter/material.dart';

class ForgotPasswordViewModel {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your email";
    }

    if (!value.contains("@")) {
      return "Enter valid email";
    }

    return null;
  }

  void dispose() {
    emailController.dispose();
  }
}