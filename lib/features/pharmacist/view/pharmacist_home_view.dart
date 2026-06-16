// ─────────────────────────────────────────────
//  Pharmacist Feature — Home View
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import '../controller/pharmacist_controller.dart';
import '../controller/pharmacist_logic.dart';
import 'widgets/counter_badge_widget.dart';
import 'widgets/request_card_widget.dart';
import 'widgets/task_card_widget.dart';

class PharmacistHomeView extends StatefulWidget {
  const PharmacistHomeView({super.key});

  @override
  State<PharmacistHomeView> createState() => _PharmacistHomeViewState();
}

class _PharmacistHomeViewState extends State<PharmacistHomeView> {
  late final PharmacistLogic _logic;
  late final PharmacistController _controller;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _logic = PharmacistLogic();
    _controller = PharmacistController(logic: _logic);
    _logic.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _logic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: GestureDetector(
            onTap: () => _controller.goToProfile(context),
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFDBEAFE),
              child: Icon(Icons.person, color: Color(0xFF1E3A8A), size: 20),
            ),
          ),
        ),
        title: const Text(
          'Pharmacist',
          style: TextStyle(
              color: Color(0xFF1E3A8A),
              fontWeight: FontWeight.bold,
              fontSize: 20),
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_none,
                  color: Colors.blueGrey, size: 26),
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.settings_outlined,
                  color: Colors.blueGrey, size: 26),
              onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        children: [
          const SizedBox(height: 16),
          const Text('Main Tasks',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87)),
          const SizedBox(height: 14),

          // ── Task Cards ──
          Row(
            children: [
              Expanded(
                child: TaskCardWidget(
                  color: const Color(0xFF1E40AF),
                  icon: Icons.add,
                  iconBg: Colors.white.withOpacity(0.2),
                  iconColor: Colors.white,
                  title: 'New medicine',
                  subtitle: 'Add medication',
                  titleColor: Colors.white,
                  subtitleColor: Colors.white70,
                  onTap: () => _controller.showAddMedicineSheet(context),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TaskCardWidget(
                  color: const Color(0xFFF1F5F9),
                  borderColor: Colors.grey.shade200,
                  icon: Icons.assignment_turned_in_outlined,
                  iconBg: const Color(0xFFDBEAFE),
                  iconColor: Colors.blue,
                  title: 'Verify',
                  subtitle: 'Prescriptions',
                  titleColor: Colors.black87,
                  subtitleColor: Colors.black54,
                  onTap: () =>
                      _controller.showVerifyPrescriptionSheet(context),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ── Counter Badges ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CounterBadgeWidget(
                  title: 'PENDING',
                  count: _logic.pendingCount,
                  bgColor: const Color(0xFFFEF3C7),
                  textColor: const Color(0xFFD97706),
                  isSelected: _logic.selectedFilter == "PENDING",
                  onTap: () => _logic.setFilter("PENDING")),
              CounterBadgeWidget(
                  title: 'STOCK',
                  count: _logic.stockCount,
                  bgColor: const Color(0xFFFEE2E2),
                  textColor: const Color(0xFFDC2626),
                  isSelected: _logic.selectedFilter == "STOCK",
                  onTap: () => _logic.setFilter("STOCK")),
              CounterBadgeWidget(
                  title: 'PICKUP',
                  count: _logic.pickupCount,
                  bgColor: const Color(0xFFDCFCE7),
                  textColor: const Color(0xFF16A34A),
                  isSelected: _logic.selectedFilter == "PICKUP",
                  onTap: () => _logic.setFilter("PICKUP")),
            ],
          ),

          const SizedBox(height: 32),

          // ── Filter Header ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Active Requests (${_logic.selectedFilter})',
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              TextButton(
                onPressed: () => _logic.setFilter("ALL"),
                style: TextButton.styleFrom(
                    backgroundColor: _logic.selectedFilter == "ALL"
                        ? Colors.blue.shade50
                        : Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 16)),
                child: const Text('ALL',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.blue)),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // ── Request Cards ──
          ..._buildFilteredCards(),

          const SizedBox(height: 50),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          if (index == 2) _controller.goToProfile(context);
        },
        selectedItemColor: const Color(0xFF1E3A8A),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined), label: 'Analysis'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  List<Widget> _buildFilteredCards() {
    final f = _logic.selectedFilter;
    return [
      if (f == "ALL" || f == "PICKUP") ...[
        RequestCardWidget(
            name: 'Ahmed Mahmoud',
            id: '#8829-AM',
            status: 'READY FOR PICKUP',
            statusBg: const Color(0xFFEFF6FF),
            statusText: Colors.blue.shade700,
            buttonText: 'Finalize',
            buttonColor: const Color(0xFF1E40AF),
            onButtonPressed: _logic.finalizePickup),
        const SizedBox(height: 16),
      ],
      if (f == "ALL" || f == "PENDING") ...[
        RequestCardWidget(
            name: 'James Wilson',
            id: '#1042-JW',
            status: 'PROCESSING',
            statusBg: const Color(0xFFFEF3C7),
            statusText: Colors.amber.shade700,
            buttonText: 'Process Rx',
            buttonColor: const Color(0xFF1E3A8A),
            onButtonPressed: _logic.processRx),
        const SizedBox(height: 16),
        RequestCardWidget(
            name: 'Sara Ahmed',
            id: '#4412-SA',
            status: 'PENDING REVIEW',
            statusBg: const Color(0xFFFFF7ED),
            statusText: Colors.orange.shade700,
            buttonText: 'Review Order',
            buttonColor: const Color(0xFFD97706),
            onButtonPressed: _logic.reviewOrder),
        const SizedBox(height: 16),
      ],
      if (f == "ALL" || f == "STOCK") ...[
        RequestCardWidget(
            name: 'Mohamed Ali',
            id: '#9931-MA',
            status: 'OUT OF STOCK',
            statusBg: const Color(0xFFFEE2E2),
            statusText: Colors.red.shade700,
            buttonText: 'Order Stock',
            buttonColor: const Color(0xFFDC2626),
            onButtonPressed: _logic.orderStock),
        const SizedBox(height: 16),
      ],
      if (f == "ALL" || f == "PICKUP")
        RequestCardWidget(
            name: 'Youssef Omar',
            id: '#5510-YO',
            status: 'COMPLETED',
            statusBg: const Color(0xFFDCFCE7),
            statusText: Colors.green.shade700,
            buttonText: 'Archive',
            buttonColor: Colors.blueGrey.shade700,
            onButtonPressed: () {}),
    ];
  }
}
