// lib/core/notifications/notification_service.dart

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    tz_data.initializeTimeZones();
    try {
      final String localTimeZone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(localTimeZone));
    } catch (e) {
      debugPrint("Failed to set local timezone, defaulting to UTC: $e");
    }

    // طلب الإذن
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings();

    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        debugPrint("Notification clicked: ${details.payload}");
      },
    );

    // Background handler
    FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
  }

  static Future<void> _backgroundHandler(RemoteMessage message) async {
    debugPrint("📩 Background message received: ${message.notification?.title}");
  }

  // إشعار فوري بعد الحجز الناجح
  static Future<void> showBookingSuccess({
    required String doctorName,
    required String time,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'appointment_channel',
      'Appointment Notifications',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      icon: '@mipmap/ic_launcher',
      largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    );

    const NotificationDetails notificationDetails = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      100,
      " Appointment Booked Successfully",
      "Your appointment with $doctorName at $time has been confirmed",
      notificationDetails,
      payload: 'booking_success',
    );
  }

  
  static Future<void> scheduleReminder({
    required int bookingId,
    required String doctorName,
    required DateTime appointmentDateTime,
  }) async {
    final now = DateTime.now();

    if (appointmentDateTime.isBefore(now)) {
      debugPrint("Appointment time is in the past, skipping reminder.");
      return;
    }

    final reminderTime = appointmentDateTime.subtract(const Duration(minutes: 30));

    if (!reminderTime.isAfter(now)) {
      const NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          'appointment_channel',
          'Appointment Notifications',
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          icon: '@mipmap/ic_launcher',
          largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
        ),
      );

      await _localNotifications.show(
        bookingId,
        "⏰ Appointment Reminder",
        "Your appointment with $doctorName is coming up soon. Don't forget!",
        notificationDetails,
        payload: 'appointment_reminder',
      );

      debugPrint("Immediate reminder sent (appointment within 30 minutes).");
      return;
    }

    try {
      await _localNotifications.zonedSchedule(
        bookingId,
        "Appointment Reminder",
        "Your appointment with $doctorName is in 30 minutes. Don't forget!",
        tz.TZDateTime.from(reminderTime, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'appointment_channel',
            'Appointment Notifications',
            importance: Importance.high,
            priority: Priority.high,
            playSound: true,
            icon: '@mipmap/ic_launcher',
            largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      );

      debugPrint(" Reminder scheduled successfully for: $reminderTime");
    } catch (e) {
      debugPrint(" Failed to schedule reminder: $e");
    }
  }

  static Future<void> cancelReminder(int bookingId) async {
    await _localNotifications.cancel(bookingId);
    debugPrint("Reminder canceled for bookingId: $bookingId");
  }
}