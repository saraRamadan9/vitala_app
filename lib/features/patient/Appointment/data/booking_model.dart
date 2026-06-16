import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String id;
  final String userId;
  final String doctorName;
  final String doctorImageUrl;
  final String specialty;
  final String date;
  final String time;
  final String status;
  final Timestamp? createdAt;
  final String? notes;

  BookingModel({
    required this.id,
    required this.userId,
    required this.doctorName,
    required this.doctorImageUrl,
    required this.specialty,
    required this.date,
    required this.time,
    this.status = "Upcoming",
    this.createdAt,
    this.notes,
  });

  factory BookingModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BookingModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      doctorName: data['doctorName'] ?? '',
      doctorImageUrl: data['doctorImageUrl'] ?? 'https://via.placeholder.com/150',
      specialty: data['specialty'] ?? '',
      date: data['date'] ?? '',
      time: data['time'] ?? '',
      status: data['status'] ?? 'Upcoming',
      createdAt: data['createdAt'],
      notes: data['notes'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'doctorName': doctorName,
      'doctorImageUrl': doctorImageUrl,
      'specialty': specialty,
      'date': date,
      'time': time,
      'status': status,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
      'notes': notes,
    };
  }
}