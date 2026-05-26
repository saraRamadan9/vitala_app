import 'package:flutter/material.dart';


class WaitingListScreen extends StatelessWidget {
  final String doctorName;
  final String specialty;

  const WaitingListScreen({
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
              const SizedBox(height: 20),
              _buildTopIcon(),
              const SizedBox(height: 24),
              const Text(
                "Waiting List",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2A8C).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "STATUS: CONFIRMED",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2A8C),
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "No Appointments Available Right Now",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2A8C),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "All appointment slots for this doctor are currently booked. You've been successfully added to the Waiting List.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF666688),
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),
            _buildInfoBox(),
            const SizedBox(height: 28),
            _buildStatsRow(),

            _buildDashboardButton(context),
            const SizedBox(height: 12),
            const Text(
              "Position refreshed: Just now",
              style: TextStyle(fontSize: 11, color: Color(0xFF888AAA)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    )
        );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF0F4FF),
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF1E2A8C), size: 18),
        ),
      ),
      title: const Text(
        "Waiting List",
        style: TextStyle(
          color: Color(0xFF1A1A2E),
          fontWeight: FontWeight.bold,
          fontSize: 17,
        ),
      ),
    );
  }

  Widget _buildTopIcon() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: const Color(0xFF1E2A8C),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(Icons.calendar_month_rounded,
              color: Colors.white, size: 46),
        ),
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFF1E2A8C),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.access_time_rounded,
              color: Colors.white, size: 16),
        ),
      ],
    );
  }

  //  INFO BOX
  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(color: const Color(0xFF1E2A8C), width: 4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: const Text(
        "We'll notify you as soon as a time slot becomes available so you can book instantly.",
        style: TextStyle(
          fontSize: 13,
          color: Color(0xFF444466),
          height: 1.5,
        ),
      ),
    );
  }

  //  STATS ROW
  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.format_list_numbered_rounded,
            label: "QUEUE POSITION",
            value: "#04",
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            icon: Icons.notifications_outlined,
            label: "ALERTS",
            value: "SMS + App",
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF1E2A8C), size: 22),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF888AAA),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }

  //  DASHBOARD BUTTON
  Widget _buildDashboardButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          // يرجع للـ Home
          Navigator.popUntil(context, (route) => route.isFirst);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2A8C),
          elevation: 4,
          shadowColor: const Color(0xFF1E2A8C).withValues(alpha: 0.4),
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
            SizedBox(width: 6),
            Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}