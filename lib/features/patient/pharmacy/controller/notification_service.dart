import 'package:flutter/material.dart';

/// Stores medicine notification requests locally.
/// ─────────────────────────────────────────────
/// How push notifications will work when backend is ready:
///
///  1. On app launch, request FCM permission and save the device token.
///  2. When the user taps "Notify Me", call your API:
///       POST /api/pharmacy/notify
///       { medicineName, deviceToken, userId }
///  3. When the medicine is added to inventory, the backend sends
///     an FCM push to all registered device tokens for that medicine.
///  4. The app receives it via FirebaseMessaging.onMessage / onBackgroundMessage.
///
/// For now this service stores requests in memory (demo mode).
/// Replace the body of [requestNotification] with your API call.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  // medicine name → true if already requested
  final Map<String, bool> _requested = {};

  bool isRequested(String medicineName) =>
      _requested[medicineName] ?? false;

  /// Returns true on success.
  Future<bool> requestNotification({
    required String medicineName,
    required BuildContext context,
  }) async {
    // ── TODO: replace with real API + FCM call ───────────────────────────────
    // final token = await FirebaseMessaging.instance.getToken();
    // await http.post(
    //   Uri.parse('https://your-api.com/pharmacy/notify'),
    //   body: jsonEncode({'medicine': medicineName, 'fcmToken': token}),
    //   headers: {'Content-Type': 'application/json'},
    // );
    // ─────────────────────────────────────────────────────────────────────────

    await Future.delayed(const Duration(milliseconds: 400)); // simulate network
    _requested[medicineName] = true;
    return true;
  }
}
