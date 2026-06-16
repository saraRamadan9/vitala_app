// ─────────────────────────────────────────────
//  Pharmacist Feature — Models
// ─────────────────────────────────────────────

class PharmacistModel {
  final String name;
  final String role;
  final String? imagePath;

  const PharmacistModel({
    required this.name,
    required this.role,
    this.imagePath,
  });

  PharmacistModel copyWith({
    String? name,
    String? role,
    String? imagePath,
  }) {
    return PharmacistModel(
      name: name ?? this.name,
      role: role ?? this.role,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}

class MedicineRequestModel {
  final String patientName;
  final String requestId;
  final RequestStatus status;

  const MedicineRequestModel({
    required this.patientName,
    required this.requestId,
    required this.status,
  });
}

enum RequestStatus {
  readyForPickup,
  processing,
  pendingReview,
  outOfStock,
  completed,
}

class TransactionModel {
  final String name;
  final String details;
  final String amount;

  const TransactionModel({
    required this.name,
    required this.details,
    required this.amount,
  });
}
