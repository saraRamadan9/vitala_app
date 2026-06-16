import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';

class ProfileController {
  final VoidCallback onStateChanged;
  final BuildContext Function() getContext;

  ProfileController({
    required this.onStateChanged,
    required this.getContext,
  });

  // ── Loading State ──
  bool isLoading = false;
  bool isSaving = false;
  String? errorMessage;

  // ── Image ──
  final ImagePicker _picker = ImagePicker();
  File? profileImage;

  // ── Controllers (IMPORTANT for your UI) ──
  final nameController = TextEditingController();
  final experienceController = TextEditingController();
  final bioController = TextEditingController();

  // ── Dropdown ──
  String selectedSpecialty = 'Cardiology';

  final List<String> specialties = [
    
  'Cardiology',
  'Dermatology',
  'Neurology',
  'Orthopedics',
  'Pediatrics',
  'Psychiatry',
  'Radiology',
  'Surgery',
  'Other',
];

  // ── Load Profile ──
  Future<void> loadProfile() async {
    isLoading = true;
    onStateChanged();

    await Future.delayed(const Duration(seconds: 1));

    nameController.text = "Dr. Jane Doe";
    experienceController.text = "10";
    bioController.text = "Medical specialist...";

    isLoading = false;
    onStateChanged();
  }

  // ── Pick Image ──
  Future<void> onPickAvatar() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (picked != null) {
      profileImage = File(picked.path);
      onStateChanged();
    }
  }

  void onSpecialtyChanged(String? value) {
    if (value == null) return;
    selectedSpecialty = value;
    onStateChanged();
  }

  // ── Save ──
  Future<void> onSave() async {
    isSaving = true;
    onStateChanged();

    await Future.delayed(const Duration(seconds: 2));

    isSaving = false;
    onStateChanged();
  }

  // ── Logout ──
  void onLogout() {
    getContext().go('/login');
  }

  void dispose() {
    nameController.dispose();
    experienceController.dispose();
    bioController.dispose();
  }
}