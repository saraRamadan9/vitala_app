
import 'package:flutter/material.dart';
import '../model/pharmacist_model.dart';

class PharmacistLogic extends ChangeNotifier {
  int pendingCount = 12;
  int stockCount = 5;
  int pickupCount = 28;

  String selectedFilter = "ALL";

  PharmacistModel pharmacist = const PharmacistModel(
    name: 'Dr. Sarah Chen',
    role: 'PHARMACIST',
  );

  // ── Sample Requests ───────────────────────
  final List<MedicineRequestModel> requests = const [
    MedicineRequestModel(
        patientName: 'Ahmed Mahmoud',
        requestId: '#8829-AM',
        status: RequestStatus.readyForPickup),
    MedicineRequestModel(
        patientName: 'James Wilson',
        requestId: '#1042-JW',
        status: RequestStatus.processing),
    MedicineRequestModel(
        patientName: 'Sara Ahmed',
        requestId: '#4412-SA',
        status: RequestStatus.pendingReview),
    MedicineRequestModel(
        patientName: 'Mohamed Ali',
        requestId: '#9931-MA',
        status: RequestStatus.outOfStock),
    MedicineRequestModel(
        patientName: 'Youssef Omar',
        requestId: '#5510-YO',
        status: RequestStatus.completed),
  ];

  // ── Sample Transactions ───────────────────
  final List<TransactionModel> transactions = const [
    TransactionModel(name: 'Sarah J. Miller', details: '2 items • 10:42 AM', amount: '\$142.50'),
    TransactionModel(name: 'David Chen',       details: '1 item • 09:15 AM',  amount: '\$89.00'),
    TransactionModel(name: 'Emma Thompson',    details: '3 items • Yesterday', amount: '\$210.30'),
  ];


  void setFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  void addMedicineToStock() {
    stockCount++;
    notifyListeners();
  }

  void verifyPrescription() {
    if (pendingCount > 0) pendingCount--;
    pickupCount++;
    notifyListeners();
  }

  void finalizePickup() {
    if (pendingCount > 0) pendingCount--;
    pickupCount++;
    notifyListeners();
  }

  void processRx() {
    if (stockCount > 0) stockCount--;
    pendingCount++;
    notifyListeners();
  }

  void reviewOrder() {
    if (pendingCount > 0) pendingCount--;
    stockCount++;
    notifyListeners();
  }

  void orderStock() {
    stockCount++;
    notifyListeners();
  }

  void updateProfileName(String name) {
    pharmacist = pharmacist.copyWith(name: name);
    notifyListeners();
  }

  void updateProfileImage(String path) {
    pharmacist = pharmacist.copyWith(imagePath: path);
    notifyListeners();
  }
}
