import 'package:flutter/material.dart';

class AppointmentScreen3 extends StatefulWidget {
  const AppointmentScreen3({super.key});

  @override
  State<AppointmentScreen3> createState() => _AppointmentScreen3State();
}

class _AppointmentScreen3State extends State<AppointmentScreen3> {
  // 0 = Upcoming, 1 = Completed, 2 = Canceled
  int selectedTab = 0;

  //  DATA
  final List<Map<String, dynamic>> completedAppointments = [
    {
      "name": "Dr. Michaeal Shahata",
      "date": "Dec 14 2026 | 11:00 AM",
      "initials": "MS",
      "avatarColor": const Color(0xFF1E2A8C),
    },
    {
      "name": "Dr. Ibrahim Ahmed",
      "date": "Oct 10 2026 | 3:00 PM",
      "initials": "IA",
      "avatarColor": const Color(0xFF2E7D32),
    },
    {
      "name": "Dr. Nancy Waleed",
      "date": "Nov 01 2026 | 2:00 AM",
      "initials": "NW",
      "avatarColor": const Color(0xFFC62828),
    },
  ];

  final List<Map<String, dynamic>> canceledAppointments = [
    {
      "name": "Dr. Maram Magdy",
      "date": "Apr 19 2026 | 3:00 AM",
      "initials": "MM",
      "avatarColor": const Color(0xFF7B1FA2),
    },
    {
      "name": "Dr. Ebtihal Elqadi",
      "date": "Feb 14 2026 | 12:00 AM",
      "initials": "EE",
      "avatarColor": const Color(0xFF00695C),
    },
    {
      "name": "Dr. Mohamed Ellabad",
      "date": "Jun 04 2026 | 1:00 AM",
      "initials": "ME",
      "avatarColor": const Color(0xFFF57F17),
    },
  ];

  // BUILD
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _buildTabs(),
          const SizedBox(height: 16),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  //  APP BAR
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF1E2A8C),
          ),
          child: const Icon(Icons.person, color: Colors.white, size: 20),
        ),
      ),
      title: const Text(
        "My Appointment",
        style: TextStyle(
          color: Color(0xFF1A1A2E),
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      actions: [
        _iconButton(Icons.search_rounded),
        const SizedBox(width: 8),
        _iconButton(Icons.more_horiz_rounded),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: const Color(0xFF1E2A8C), size: 18),
    );
  }

  // TABS
  Widget _buildTabs() {
    final tabs = ["Upcoming", "Completed", "Canceled"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(tabs.length, (index) {
        final bool isSelected = selectedTab == index;
        return GestureDetector(
          onTap: () => setState(() => selectedTab = index),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isSelected
                      ? const Color(0xFF1E2A8C)
                      : Colors.transparent,
                  width: 2.5,
                ),
              ),
            ),
            child: Text(
              tabs[index],
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                color: isSelected
                    ? const Color(0xFF1E2A8C)
                    : const Color(0xFF888AAA),
              ),
            ),
          ),
        );
      }),
    );
  }

  //  CONTENT
  Widget _buildContent() {
    if (selectedTab == 0) return _buildUpcoming();
    if (selectedTab == 1) return _buildList(completedAppointments, "completed");
    return _buildList(canceledAppointments, "canceled");
  }

  //  UPCOMING (empty state)
  Widget _buildUpcoming() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Clipboard icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.assignment_outlined,
                size: 64,
                color: Color(0xFF1E2A8C),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "You don't have an appointment yet",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2A8C),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "You don't have a doctor's appointment scheduled at the moment",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF888AAA),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  //  LIST (Completed / Canceled)
  Widget _buildList(List<Map<String, dynamic>> items, String type) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: items.length,
      itemBuilder: (context, index) =>
          _buildAppointmentCard(items[index], type),
    );
  }

  Widget _buildAppointmentCard(Map<String, dynamic> item, String type) {
    final bool isCompleted = type == "completed";
    final Color statusColor = isCompleted
        ? const Color(0xFF2E7D32)
        : const Color(0xFFE53935);
    final Color statusBg = isCompleted
        ? const Color(0xFFE8F5E9)
        : const Color(0xFFFFEBEE);
    final String statusText = isCompleted ? "Completed" : "Canceled";

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: (item["avatarColor"] as Color).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                item["initials"],
                style: TextStyle(
                  color: item["avatarColor"] as Color,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 6),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item["date"],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888AAA),
                  ),
                ),
                const SizedBox(height: 10),
                // Buttons
                Row(
                  children: [
                    Expanded(child: _buildOutlineButton("Book again")),
                    const SizedBox(width: 8),
                    Expanded(child: _buildFilledButton("Leave a Review")),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutlineButton(String label) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF1E2A8C)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2A8C),
          ),
        ),
      ),
    );
  }

  Widget _buildFilledButton(String label) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2A8C),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  //  BOTTOM NAV
}
