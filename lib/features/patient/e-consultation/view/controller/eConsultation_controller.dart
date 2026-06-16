class EconsultationController {
  List<Map<String, String>> doctors = [
    {"name": "Dr. Sarah", "image": "assets/doc1.png"},
    {"name": "Dr. Ahmed", "image": "assets/doc2.png"},
    {"name": "Dr. Mona", "image": "assets/doc3.png"},
    {"name": "Dr. Ali", "image": "assets/doc4.png"},
    {"name": "Dr. Omar", "image": "assets/doc5.png"},
    {"name": "Dr. Nour", "image": "https://www.pngarts.com/files/3/Doctor-PNG-Photo.png"},
  ];

  List<Map<String, String>> filteredDoctors = [];

  EconsultationController() {
    filteredDoctors = doctors;
  }

  void search(String value) {
    filteredDoctors = doctors
        .where((doc) =>
            doc["name"]!.toLowerCase().contains(value.toLowerCase()))
        .toList();
  }
}