class PatientController {
  // =========================
  // Schedule Data
  // =========================
  final List<Map<String, dynamic>> appointments = [
    {
      "time": "09:00 AM",
      "name": "James Peterson",
      "type": "General Checkup",
      "duration": "30 min",
    },
    {
      "time": "10:30 AM",
      "name": "Linda Chen",
      "type": "Follow-up Surgery",
      "duration": "45 min",
    },
    {
      "time": "11:45 AM",
      "name": "",
      "type": "AVAILABLE",
      "duration": "",
      "isAvailable": true,
    },
    {
      "time": "01:00 PM",
      "name": "Robert Wilson",
      "type": "Blood Test Results",
      "duration": "15 min",
    },
    {
      "time": "02:30 PM",
      "name": "Sarah Jenkins",
      "type": "Immunization",
      "duration": "25 min",
    },
  ];

  // =========================
  // Patient Data
  // =========================
  final Map<String, dynamic> patient = {
    "name": "Sarah Jenkins",
    "id": "PID-862354",
    "age": "34 Years",
    "bloodType": "O+",
    "height": "165 cm",
    "weight": "68 kg",
    "appointmentDate": "Oct 24, 2023",
    "appointmentTime": "10:30 AM",
    "medications": "Losapril 10mg - Once Daily",
    "allergies": "Penicillin",
    "conditions": [
      {"name": "Gastritis", "status": "DIAGNOSED 2022"},
      {"name": "GERD", "status": "OBSERVATION"},
    ],
  };

  // =========================
  // Calendar State
  // =========================
  int selectedDayIndex = 0;

  List<Map<String, String>> weekDays = [
    {"day": "Mon", "date": "12"},
    {"day": "Tue", "date": "13"},
    {"day": "Wed", "date": "14"},
    {"day": "Thu", "date": "15"},
    {"day": "Fri", "date": "16"},
    {"day": "Sat", "date": "17"},
    {"day": "Sun", "date": "18"},
  ];

  String currentMonth = "June 2026";

  // =========================
  // Prescription Data
  // =========================
  String medicationName = '';
  String dosage = '500mg';
  String duration = '7 days';
  String frequency = 'Once daily';
  String additionalInstructions = 'Take with food, avoid alcohol, etc.';
  String prescriptionDate = '';

  // =========================
  // Callback
  // =========================
  Function()? onStateChanged;

  // =========================
  // Calendar Actions
  // =========================
  void selectDay(int index) {
    selectedDayIndex = index;
    onStateChanged?.call();
  }

  void nextWeek() {
    selectedDayIndex = 0;
    onStateChanged?.call();
  }

  void previousWeek() {
    selectedDayIndex = 0;
    onStateChanged?.call();
  }

  // =========================
  // Prescription Updates
  // =========================
  void updateMedicationName(String value) {
    medicationName = value;
    onStateChanged?.call();
  }

  void updateDosage(String value) {
    dosage = value;
    onStateChanged?.call();
  }

  void cancelAppointment(int index) {
  appointments.removeAt(index);
  onStateChanged?.call();
}

  void updateDuration(String value) {
    duration = value;
    onStateChanged?.call();
  }

  void updateFrequency(String value) {
    frequency = value;
    onStateChanged?.call();
  }

  void updateAdditionalInstructions(String value) {
    additionalInstructions = value;
    onStateChanged?.call();
  }

  void updatePrescriptionDate(String value) {
    prescriptionDate = value;
    onStateChanged?.call();
  }

  void savePrescription() {
    print('✅ Prescription Saved Successfully');
    print('Medication: $medicationName');
    print('Dosage: $dosage');
    print('Duration: $duration');
    print('Frequency: $frequency');
    print('Instructions: $additionalInstructions');
  }

  void startConsultation() {
    print('🩺 Starting Consultation with ${patient['name']}');
  }
}