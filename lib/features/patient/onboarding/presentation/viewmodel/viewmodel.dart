import 'package:flutter/material.dart';

class OnboardingViewModel {
  final PageController controller = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/doctor.png",
      "title": "Find Your Specialist",
      "subtitle": "Book appointments with top doctors easily"
    },
    {
      "image": "assets/image 1.png",
      "title": "Search Pharmacy",
      "subtitle": "Find nearby pharmacies and medicines"
    },
    {
      "image": "assets/image 2.png",
      "title": "Get Connected",
      "subtitle": "Stay connected with healthcare providers"
    },
  ];

  void onPageChanged(int index) {
    currentIndex = index;
  }
}