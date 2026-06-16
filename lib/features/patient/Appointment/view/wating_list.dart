import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/Appointment/view/home_appointment.dart';

class WaitingListScreenpatient extends StatelessWidget {
  final String doctorName;
  final String specialty;

  const WaitingListScreenpatient({
    super.key,
    required this.doctorName,
    required this.specialty,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              _buildTopIcon(),
              const SizedBox(height: 30),

              const Text(
                "Waiting List",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E2A8C).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Text(
                  "STATUS: ON WAITING LIST",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2A8C),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "You are now on the waiting list",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "If a slot becomes available, we will notify you immediately.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.5,
                  height: 1.5,
                  color: Color(0xFF666688),
                ),
              ),

              const SizedBox(height: 40),
              _buildInfoBox(),
              const SizedBox(height: 40),

              _buildDashboardButton(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── AppBar ─────────────────────────

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF0F4FF),
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F4FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.west_rounded,
            color: Color(0xFF1E2A8C),
            size: 18,
          ),
        ),
      ),
      title: const Text(
        "Waiting List",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }

  // ───────────────────────── UI ─────────────────────────

  Widget _buildTopIcon() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: const Color(0xFF1E2A8C),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.hourglass_bottom_rounded,
            color: Colors.white,
            size: 50,
          ),
        ),
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: Color(0xFF1E2A8C),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.notifications_active,
            color: Colors.white,
            size: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF1E2A8C).withValues(alpha: 0.2),
        ),
      ),
      child: const Column(
        children: [
          Icon(Icons.info_outline, color: Color(0xFF1E2A8C), size: 28),
          SizedBox(height: 12),
          Text(
            "We'll send you a notification as soon as a time slot opens up.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.5, height: 1.6),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── FIXED BUTTON ─────────────────────────

  Widget _buildDashboardButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const HomeAppointment(),
            ),
            (route) => false,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2A8C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Back to Dashboard",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }
}