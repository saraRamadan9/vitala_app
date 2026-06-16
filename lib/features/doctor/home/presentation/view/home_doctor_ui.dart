// ============================================================
//  HOME DOCTOR — UI / Design Layer
//  File: home_doctor_ui.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:vitala_app/features/doctor/home/controller/home_doctor_logic.dart';

// ─── Colours ─────────────────────────────────────────────────
class AppColors {
  static const primary    = Color(0xFF1A3C8F);
  static const accent     = Color(0xFFF5A623);
  static const background = Color(0xFFF4F6FB);
  static const cardBg     = Color(0xFFFFFFFF);
  static const textDark   = Color(0xFF1C1C3A);
  static const textLight  = Color(0xFF8A8FA8);
  static const divider    = Color(0xFFE8EAF0);
  static const badgeBg    = Color(0xFFFFF3DC);
}

// ─── Text Styles ─────────────────────────────────────────────
class AppTextStyles {
  static const doctorName = TextStyle(
    fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark,
  );
  static const specialization = TextStyle(
    fontSize: 12, color: AppColors.textLight,
  );
  static const dateLabel = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textDark,
  );
  static const statNumber = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w800,
    color: AppColors.primary, letterSpacing: -1,
  );
  static const statNumberAccent = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w800,
    color: AppColors.accent, letterSpacing: -1,
  );
  static const statLabel = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w600,
    color: AppColors.textLight, letterSpacing: 0.6,
  );
  static const sectionTitle = TextStyle(
    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textDark,
  );
  static const actionLabel = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w600,
    color: AppColors.textDark, height: 1.4,
  );
}

// ─── Root Screen ─────────────────────────────────────────────
class HomeDoctorScreen extends StatefulWidget {
  const HomeDoctorScreen({super.key});

  @override
  State<HomeDoctorScreen> createState() => _HomeDoctorScreenState();
}

class _HomeDoctorScreenState extends State<HomeDoctorScreen> {
  late final HomeDoctorController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = HomeDoctorController(onStateChanged: () => setState(() {}));
    _ctrl.loadStats(); // جيب البيانات من الـ API أول ما الصفحة تفتح
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: _ctrl.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : _ctrl.errorMessage != null
              ? _ErrorView(
                  message: _ctrl.errorMessage!,
                  onRetry: _ctrl.loadStats,
                )
              : _buildBody(),
      bottomNavigationBar: _BottomNavBar(
        currentIndex: _ctrl.currentNavIndex,
        onTap: (i) => _ctrl.onNavTap(i, context),
      ),
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DoctorCard(doctor: _ctrl.doctor),
            const SizedBox(height: 16),
            _DateBanner(
              label:        _ctrl.dateLabel,
              patientCount: _ctrl.todayAppointments,
            ),
            const SizedBox(height: 16),
            _StatsRow(
              appointments: _ctrl.todayAppointments,
              waiting:      _ctrl.waitingList,
            ),
            const SizedBox(height: 28),
            Text('Quick Actions', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 14),
            _QuickActionsGrid(
              actions: _ctrl.quickActions,
              onTap:   (a) => _ctrl.onQuickActionTap(context, a),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      titleSpacing: 20,
      title: const Text(
        'Home Doctor',
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
          onPressed: () => _ctrl.onBellTap(context),
        ),
        const SizedBox(width: 6),
      ],
    );
  }
}

// ─── Error View ───────────────────────────────────────────────
class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 48, color: AppColors.textLight),
            const SizedBox(height: 16),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textLight, fontSize: 14)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              child: const Text('Retry', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Doctor Card ──────────────────────────────────────────────
class _DoctorCard extends StatelessWidget {
  final Doctor doctor;
  const _DoctorCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.07),
            blurRadius: 12, offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.divider,
            backgroundImage: doctor.avatarUrl != null
                ? NetworkImage(doctor.avatarUrl!)
                : null,
            child: doctor.avatarUrl == null
                ? const Icon(Icons.person, size: 30, color: AppColors.primary)
                : null,
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(doctor.name,           style: AppTextStyles.doctorName),
              const SizedBox(height: 2),
              Text(doctor.specialization, style: AppTextStyles.specialization),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Date Banner ─────────────────────────────────────────────
class _DateBanner extends StatelessWidget {
  final String label;
  final int patientCount;
  const _DateBanner({required this.label, required this.patientCount});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$label — $patientCount patients today',
      style: AppTextStyles.dateLabel,
    );
  }
}

// ─── Stats Row ────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  final int appointments;
  final int waiting;
  const _StatsRow({required this.appointments, required this.waiting});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.calendar_today_outlined, iconColor: AppColors.primary,
            label: "TODAY'S APPOINTMENTS",       value: appointments.toString(),
            valueStyle: AppTextStyles.statNumber, bgColor: AppColors.cardBg,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.access_time_rounded, iconColor: AppColors.accent,
            label: 'WAITING LIST',           value: waiting.toString(),
            valueStyle: AppTextStyles.statNumberAccent, bgColor: AppColors.badgeBg,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final TextStyle valueStyle;
  final Color bgColor;

  const _StatCard({
    required this.icon, required this.iconColor, required this.label,
    required this.value, required this.valueStyle, required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8, offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(label,
                    style: AppTextStyles.statLabel,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: valueStyle),
        ],
      ),
    );
  }
}

// ─── Quick Actions Grid ───────────────────────────────────────
class _QuickActionsGrid extends StatelessWidget {
  final List<QuickAction> actions;
  final void Function(QuickAction) onTap;
  const _QuickActionsGrid({required this.actions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.15,
      children: actions
          .map((a) => _ActionTile(action: a, onTap: () => onTap(a)))
          .toList(),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final QuickAction action;
  final VoidCallback onTap;
  const _ActionTile({required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10, offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.09),
                shape: BoxShape.circle,
              ),
              child: Icon(action.icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: 10),
            Text(action.label,
                style: AppTextStyles.actionLabel,
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ─── Bottom Navigation Bar ────────────────────────────────────
class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int) onTap;
  const _BottomNavBar({required this.currentIndex, required this.onTap});

  static const _items = <_NavItem>[
    _NavItem(icon: Icons.home_outlined,           activeIcon: Icons.home_rounded,           label: 'Home'),
    _NavItem(icon: Icons.calendar_month_outlined, activeIcon: Icons.calendar_month_rounded, label: 'Schedule'),
    _NavItem(icon: Icons.people_outline,          activeIcon: Icons.people_rounded,         label: 'Patients'),
    _NavItem(icon: Icons.person_outline,          activeIcon: Icons.person_rounded,         label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16, offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (i) {
              final item   = _items[i];
              final active = i == currentIndex;
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 72,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active ? item.activeIcon : item.icon,
                        size: 24,
                        color: active ? AppColors.primary : AppColors.textLight,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w500,
                          color: active ? AppColors.primary : AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem({required this.icon, required this.activeIcon, required this.label});
}
