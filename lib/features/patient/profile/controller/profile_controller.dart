import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class ProfileController {
  static final ProfileController _instance = ProfileController._internal();
  factory ProfileController() => _instance;
  ProfileController._internal();

  final ValueNotifier<File?> profileImageNotifier = ValueNotifier(null);

  File? get profileImage => profileImageNotifier.value;
  set profileImage(File? file) => profileImageNotifier.value = file;

  final ImagePicker _picker = ImagePicker();

  String age = '';
  String bloodType = '';
  String weight = '';
  String height = '';

  Future<void> uploadProfileImage(VoidCallback? onImageUpdated) async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        profileImage = File(pickedFile.path);
        debugPrint("Profile image updated successfully");
        onImageUpdated?.call();
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  void updateAge(String value) => age = value;
  void updateBloodType(String value) => bloodType = value;
  void updateWeight(String value) => weight = value;
  void updateHeight(String value) => height = value;

  void logout(BuildContext context) => context.go('/login');
  void goToMedicalHistory(BuildContext context) =>
      context.push(AppRoutes.medicalHistory);
  void goToAppointments(BuildContext context) =>
      context.go('/appointment3');



  void goToOrders(BuildContext context) => context.go('/cardview');

  void goToPrescription(BuildContext context) =>
      context.go(AppRoutes.presciptions);
  void goToWallet(BuildContext context) => context.go('/WalletScreen');

}