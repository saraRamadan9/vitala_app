// ============================================================
//  HOME DOCTOR — Logic / Controller Layer
//  File: home_doctor_logic.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
// ─── Models ──────────────────────────────────────────────────

class Doctor {
  final String name;
  final String specialization;
  final String? avatarUrl;

  const Doctor({
    required this.name,
    required this.specialization,
    this.avatarUrl,
  });
}

class DashboardStats {
  final int todayAppointments;
  final int waitingList;

  const DashboardStats({
    required this.todayAppointments,
    required this.waitingList,
  });
}

class QuickAction {
  final String id;
  final String label;
  final IconData icon;

  const QuickAction({
    required this.id,
    required this.label,
    required this.icon,
  });
}

// ─── API Service (استبدل بـ http أو dio حسب مشروعك) ──────────

class ApiService {
  /// استبدل الـ URL ده بـ endpoint الحقيقي
  static Future<DashboardStats> fetchDashboardStats() async {
    // TODO: استبدل بـ http call حقيقي — مثال:
    // final res = await http.get(Uri.parse('https://your-api.com/dashboard/stats'));
    // final json = jsonDecode(res.body);
    // return DashboardStats(
    //   todayAppointments: json['today_appointments'],
    //   waitingList:       json['waiting_list'],
    // );

    // Simulated network delay
    await Future.delayed(const Duration(seconds: 1));

    // بيانات تجريبية — احذفها لما تربط الـ API الحقيقي
    return const DashboardStats(
      todayAppointments: 8,
      waitingList: 2,
    );
  }
}

// ─── Controller ──────────────────────────────────────────────

class HomeDoctorController {
  final VoidCallback onStateChanged;

  HomeDoctorController({required this.onStateChanged});

  // ── Doctor ────────────────────────────────────────────────
  final Doctor doctor = const Doctor(
    name: 'Doctor Naglaa',
    specialization: 'Cardiologist',
    avatarUrl: null,
  );

  // ── Stats (بتيجي من الـ API) ──────────────────────────────
  int  todayAppointments = 0;
  int  waitingList       = 0;
  bool isLoading         = true;
  String? errorMessage;

  Future<void> loadStats() async {
    isLoading    = true;
    errorMessage = null;
    onStateChanged();

    try {
      final stats = await ApiService.fetchDashboardStats();
      todayAppointments = stats.todayAppointments;
      waitingList       = stats.waitingList;
    } catch (e) {
      errorMessage = 'Failed to load data. Please try again.';
    } finally {
      isLoading = false;
      onStateChanged();
    }
  }

  // ── Date Label ────────────────────────────────────────────
  String get dateLabel {
    final now = DateTime.now();
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    const days = [
      'Monday', 'Tuesday', 'Wednesday',
      'Thursday', 'Friday', 'Saturday', 'Sunday',
    ];
    return '${days[now.weekday - 1]}, ${months[now.month]} ${now.day}';
  }

  // ── Quick Actions ─────────────────────────────────────────
  final List<QuickAction> quickActions = const [
    QuickAction(id: 'consultation',  label: 'E-consultation',     icon: Icons.phone_outlined),
    QuickAction(id: 'schedule',      label: 'My\nSchedule',       icon: Icons.calendar_today_outlined),
    QuickAction(id: 'availability',  label: 'Availability\nTime', icon: Icons.access_time_rounded),
    QuickAction(id: 'waiting_list',  label: 'Waiting\nList',      icon: Icons.format_list_bulleted_rounded),
  ];

  // ── Bottom Navigation ─────────────────────────────────────
  int currentNavIndex = 0;

  void onNavTap(int index, BuildContext context) {
    if (index == currentNavIndex) return;
    currentNavIndex = index;
    onStateChanged();
    _navigateToNavPage(index, context);
  }

  void _navigateToNavPage(int index, BuildContext context) {
    switch (index) {
      case 1:
      GoRouter.of(context).pushNamed(AppRoutes.Patientappointment);
        break;
      case 2:
        Navigator.pushNamed(context, '/patients');
        break;
      case 3:
        GoRouter.of(context).pushNamed(AppRoutes.profiledoctor);  
        break;
      
    }
  }

 void onQuickActionTap(BuildContext context, QuickAction action) {
  switch (action.id) {
    /*case 'consultation':
      GoRouter.of(context).pushNamed(AppRoutes.econsultation);
      break;*/

    case 'schedule':
      GoRouter.of(context).pushNamed(AppRoutes.Patientappointment);
      break;

    case 'availability':
      GoRouter.of(context).pushNamed(AppRoutes.AvailabilityTimeScreen);
      break;

    case 'waiting_list':
      GoRouter.of(context).pushNamed(AppRoutes.WaitingListApp);
      break;
  }
}

  void onBellTap(BuildContext context) {
 // GoRouter.of(context).pushNamed(AppRoutes.notifications);
}

  void dispose() {}
}
