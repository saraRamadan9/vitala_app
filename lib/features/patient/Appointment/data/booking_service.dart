// lib/features/patient/Appointment/data/booking_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'booking_model.dart';
import 'package:vitala_app/core/notifications/notification_service.dart';   // ← مهم جداً

class BookingService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference get _bookingsCollection => _db.collection('booking');

  /// إنشاء حجز جديد
  Future<String> createBooking({
    required String doctorName,
    required String doctorImageUrl,
    required String specialty,
    required String date,
    required String time,
    String status = "Upcoming",
    String? notes,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");

    final bookingRef = _bookingsCollection.doc();

    final booking = BookingModel(
      id: bookingRef.id,
      userId: user.uid,
      doctorName: doctorName,
      doctorImageUrl: doctorImageUrl,
      specialty: specialty,
      date: date,
      time: time,
      status: status,
      notes: notes,
    );

    await bookingRef.set(booking.toFirestore());
    return bookingRef.id;
  }

  /// جلب جميع حجوزات المستخدم
  Stream<List<BookingModel>> getUserBookings() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return _bookingsCollection
        .where('userId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => BookingModel.fromFirestore(doc)).toList());
  }

  /// تحديث حالة الحجز
  Future<void> updateBookingStatus(String bookingId, String newStatus) async {
    await _bookingsCollection.doc(bookingId).update({
      'status': newStatus,
    });
  }

  /// إلغاء حجز + إلغاء التذكير
  Future<void> cancelBooking(String bookingId) async {
    await updateBookingStatus(bookingId, 'Canceled');
    
    // إلغاء التذكير المجدول
    try {
      await NotificationService.cancelReminder(bookingId.hashCode);
    } catch (e) {
      debugPrint("Failed to cancel reminder: $e");
    }
  }

  /// تحديد الحجز كمكتمل
  Future<void> markAsCompleted(String bookingId) async {
    await updateBookingStatus(bookingId, 'Completed');
    
    // إلغاء التذكير لأن الحجز اكتمل
    try {
      await NotificationService.cancelReminder(bookingId.hashCode);
    } catch (e) {
      debugPrint("Failed to cancel reminder: $e");
    }
  }

  /// جلب حجز واحد بالـ ID
  Future<BookingModel?> getBookingById(String bookingId) async {
    final doc = await _bookingsCollection.doc(bookingId).get();
    if (doc.exists) {
      return BookingModel.fromFirestore(doc);
    }
    return null;
  }

  /// حذف حجز نهائياً (اختياري)
  Future<void> deleteBooking(String bookingId) async {
    await _bookingsCollection.doc(bookingId).delete();
    try {
      await NotificationService.cancelReminder(bookingId.hashCode);
    } catch (e) {
      debugPrint("Failed to cancel reminder: $e");
    }
  }
}