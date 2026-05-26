class MedicalHistoryController {
  static final MedicalHistoryController _instance = MedicalHistoryController._internal();
  factory MedicalHistoryController() => _instance;
  MedicalHistoryController._internal();

  // Regular Medications
  List<Map<String, String>> medications = [
    {"name": "Metformin", "dose": "500mg", "frequency": "Twice daily"},
  ];

  // Known Allergies (متعددة)
  List<String> allergies = [];

  // Past Conditions per category
  Map<String, List<Map<String, String>>> pastConditions = {};

  // ============== Medications ==============
  void addMedication(String name, String dose, String frequency) {
    medications.add({
      "name": name,
      "dose": dose,
      "frequency": frequency,
    });
  }

  void removeMedication(int index) {
    if (index >= 0 && index < medications.length) {
      medications.removeAt(index);
    }
  }

  // ============== Allergies ==============
  void addAllergy(String allergy) {
    if (allergy.isNotEmpty && !allergies.contains(allergy)) {
      allergies.add(allergy);
    }
  }

  void removeAllergy(String allergy) {
    allergies.remove(allergy);
  }

  // ============== Past Conditions ==============
  void addPastCondition(String category, String condition, String notes) {
    pastConditions.putIfAbsent(category, () => []);
    pastConditions[category]!.add({
      "condition": condition,
      "notes": notes,
    });
  }
}