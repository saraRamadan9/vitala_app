// lib/features/patient/Appointment/controller/apointment_viewmodel.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vitala_app/core/notifications/notification_service.dart';
import '../data/booking_service.dart';

class AppointmentViewModel extends ChangeNotifier {
  final BookingService _bookingService = BookingService();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> confirmAppointment({
    required String doctorName,
    required String doctorImageUrl,
    required String specialty,
    required String date,
    required String time,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final bookingId = await _bookingService.createBooking(
        doctorName: doctorName,
        doctorImageUrl: doctorImageUrl,
        specialty: specialty,
        date: date,
        time: time,
        status: "Upcoming", // صريح
      );

      // إشعار فوري
      await NotificationService.showBookingSuccess(
        doctorName: doctorName,
        time: time,
      );

      // تذكير قبل 30 دقيقة
      try {
        final appointmentDateTime = _parseAppointmentDate(date, time);
        await NotificationService.scheduleReminder(
          bookingId: bookingId.hashCode,
          doctorName: doctorName,
          appointmentDateTime: appointmentDateTime,
        );
      } catch (e) {
        debugPrint("Reminder scheduling failed: $e");
      }

      return true;
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Confirm Appointment Error: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  DateTime _parseAppointmentDate(String dateStr, String timeStr) {
    try {
      final date = DateFormat("MMMM dd, yyyy").parse(dateStr);
      final time = DateFormat("hh:mm a").parse(timeStr);

      return DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    } catch (e) {
      debugPrint("Date parsing error: $e");
      return DateTime.now().add(const Duration(hours: 3));
    }
  }
}