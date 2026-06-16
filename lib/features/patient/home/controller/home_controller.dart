// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class HomeController {
  final ValueNotifier<String> userName = ValueNotifier("");
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  final List<Map<String, dynamic>> specialists = [
    {"title": "Doctor", "image": "assets/medical-team_.png"},
    {"title": "Pharmacy", "image": "assets/tablet_.png"},
    {"title": "reward", "image": "assets/reward.png"},
    {"title": "Labs", "image": "assets/microscope_.png"},
    {"title": "e-Consultation", "image": "assets/telemedicine_.png"},
    {"title": "Reports", "image": "assets/enrollment_.png"},
  ];

  Future<void> loadUserData() async {
    isLoading.value = true;

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Try Firestore first (has the name saved on register)
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        if (doc.exists) {
          final data = doc.data() as Map<String, dynamic>;
          // Try displayName field first, then email prefix as fallback
          final name = data['displayName'] as String? ??
              data['name'] as String? ??
              user.displayName ??
              user.email?.split('@').first ??
              'User';
          userName.value = name;
        } else {
          // Fallback to Firebase Auth displayName (Google accounts)
          userName.value = user.displayName ??
              user.email?.split('@').first ??
              'User';
        }
      }

    } catch (e) {
      debugPrint("HomeController loadUserData error: $e");
      userName.value = "User";
    } finally {
      isLoading.value = false;
    }
  }

  String getRouteForSpecialist(String title) {
    switch (title) {
      case "Doctor":
        return AppRoutes.appointment;
      case "Pharmacy":
        return AppRoutes.pharmacy;
      case "Labs":
        return AppRoutes.labs;
      case "e-Consultation":
        return AppRoutes.eConsultation;
      case "Reports":
        return AppRoutes.medicalHistory;
      case "reward":
        return AppRoutes.rewards;
      default:
        return AppRoutes.home;
    }
  }

  void dispose() {
    userName.dispose();
    isLoading.dispose();
  }
}
