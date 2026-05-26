// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class HomeController {
  final ValueNotifier<String> userName = ValueNotifier("");
  final ValueNotifier<String> location = ValueNotifier("");
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  final List<Map<String, dynamic>> specialists = [
    {"title": "Doctor", "image": "assets/medical-team_.png"},
    {"title": "Pharmacy", "image": "assets/tablet_.png"},
    {"title": "Hospitals", "image": "assets/hospital_.png"},
    {"title": "Labs", "image": "assets/microscope_.png"},
    {"title": "e-Consultation", "image": "assets/telemedicine_.png"},
    {"title": "Reports", "image": "assets/enrollment_.png"},
  ];

  Future<void> loadUserData() async {
    isLoading.value = true;


    userName.value = "Sara";
    location.value = "Ismailia";

    isLoading.value = false;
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
      // case "Hospitals":
        // return AppRoutes.home; 
      default:
        return AppRoutes.home;
    }
  }

  void dispose() {
    userName.dispose();
    location.dispose();
    isLoading.dispose();
  }
}