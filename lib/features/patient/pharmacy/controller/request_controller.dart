import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RequestMedicineController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController medicineNameController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  File? selectedImage;
  bool notifyWhenAvailable = true;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image != null) {
      selectedImage = File(image.path);
    }
  }

  void toggleNotify(bool value) {
    notifyWhenAvailable = value;
  }

  Future<bool> submitRequest() async {
    if (formKey.currentState!.validate()) {
      try {
        // TODO: Connect with Firebase or your backend here
        print(" Request Submitted Successfully");
        return true;
      } catch (e) {
        print(" Error: $e");
        return false;
      }
    }
    return false;
  }

  void dispose() {
    medicineNameController.dispose();
    notesController.dispose();
  }
}