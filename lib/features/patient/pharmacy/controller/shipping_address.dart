import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShippingAddressController {
  final emailController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final streetController = TextEditingController();
  final buildingController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

 
  bool setAsDefault = false;
  String? selectedState;
  String? selectedCity;
  String? selectedNeighborhood;
  String selectedPhoneCode = '+20';

 
  final List<String> states = [
    'Cairo',
    'Giza',
    'Alexandria',
    'Ismailia',
    'Suez',
    'Port Said',
    'Luxor',
    'Aswan',
  ];

  final Map<String, List<String>> citiesByState = {
    'Cairo': ['Nasr City', 'Heliopolis', 'Maadi', 'Zamalek'],
    'Giza': ['6th of October', 'Sheikh Zayed', 'Dokki', 'Mohandessin'],
    'Alexandria': ['Smouha', 'Sporting', 'Miami', 'Stanley'],
    'Ismailia': ['Ismailia City', 'Fayid', 'Qantara'],
    'Suez': ['Suez City', 'Ain Sokhna'],
    'Port Said': ['Port Said City', 'Port Fouad'],
    'Luxor': ['Luxor City', 'Karnak'],
    'Aswan': ['Aswan City', 'Edfu'],
  };

  final Map<String, List<String>> neighborhoodsByCity = {
    'Nasr City': ['Zone 1', 'Zone 2', 'Zone 3'],
    'Heliopolis': ['Korba', 'Roxy', 'Nouzha'],
    'Maadi': ['Maadi Degla', 'Maadi Sarayat'],
    'Ismailia City': ['El Shallafa', 'El Nefisha', 'El Manara'],
  };

  List<String> get cities =>
      selectedState != null ? (citiesByState[selectedState] ?? []) : [];

  List<String> get neighborhoods =>
      selectedCity != null ? (neighborhoodsByCity[selectedCity] ?? []) : [];

  final List<String> phoneCodes = ['+20', '+1', '+44', '+966', '+971'];

  void onStateChanged(String? value) {
    selectedState = value;
    selectedCity = null;
    selectedNeighborhood = null;
  }

  void onCityChanged(String? value) {
    selectedCity = value;
    selectedNeighborhood = null;
  }

  void onNeighborhoodChanged(String? value) {
    selectedNeighborhood = value;
  }

  void onDefaultToggled(bool value) {
    setAsDefault = value;
  }

  void onPhoneCodeChanged(String? value) {
    if (value != null) selectedPhoneCode = value;
  }

  Future<void> saveAddress(BuildContext context) async {
    if (formKey.currentState?.validate() != true) return;

  

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Address saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );
    context.pop();
  }

  void goBack(BuildContext context) => context.pop();

  void dispose() {
    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    streetController.dispose();
    buildingController.dispose();
    phoneController.dispose();
  }
}