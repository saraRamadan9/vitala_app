// ─────────────────────────────────────────────
//  Pharmacist Feature — Pharmacy Manager View
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import '../controller/pharmacist_controller.dart';
import '../controller/pharmacist_logic.dart';

class PharmacyManagerView extends StatelessWidget {
  const PharmacyManagerView({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller بدون logic ثقيل — الشاشة دي static display
    final controller = PharmacistController(logic: PharmacistLogic());

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF1E3A8A)),
            onPressed: () {}),
        title: const Text('Pharmacy Manager',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
                fontSize: 18)),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_none,
                  color: Color(0xFF1E3A8A)),
              onPressed: () {})
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                const SizedBox(height: 10),

                // ── Tabs ──
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Expanded(child: _buildTab('Summary', false)),
                      Expanded(child: _buildTab('Sales', true)),
                      Expanded(child: _buildTab('Inventory', false)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ── Revenue Card ──
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: Colors.grey.shade200, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('MONTHLY REVENUE',
                              style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(8)),
                            child: const Text('+12.5%',
                                style: TextStyle(
                                    color: Color(0xFF16A34A),
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const Text('\$42,850.00',
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A))),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildBar(50, false),
                          _buildBar(90, true),
                          _buildBar(60, false),
                          _buildBar(100, true),
                          _buildBar(45, false),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Center(
                          child: Text(
                              'Compared to \$38,100 last month',
                              style: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontSize: 12))),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Top Categories ──
                const Text('Top Categories',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E3A8A))),
                const SizedBox(height: 12),
                SizedBox(
                  height: 110,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryCard('Prescription', '\$28,400',
                          Icons.description_outlined),
                      _buildCategoryCard(
                          'OTC', '\$9,250', Icons.local_hospital_outlined),
                      _buildCategoryCard(
                          'Supplies', '\$5,000', Icons.vaccines_outlined),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // ── Recent Transactions ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Recent Transactions',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E3A8A))),
                    TextButton(
                        onPressed: () {},
                        child: const Text('View All',
                            style: TextStyle(
                                color: Color(0xFF1E6091),
                                fontWeight: FontWeight.bold))),
                  ],
                ),
                _buildTransaction(
                    'Sarah J. Miller', '2 items • 10:42 AM', '\$142.50'),
                _buildTransaction(
                    'David Chen', '1 item • 09:15 AM', '\$89.00'),
                _buildTransaction(
                    'Emma Thompson', '3 items • Yesterday', '\$210.30'),
                const SizedBox(height: 20),
              ],
            ),
          ),

          // ── Bottom Nav ──
          _buildBottomNav(context, controller),
        ],
      ),
    );
  }

  Widget _buildTab(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05), blurRadius: 4)
                ]
              : null),
      child: Center(
          child: Text(text,
              style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF1E3A8A)
                      : Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 13))),
    );
  }

  Widget _buildBar(double height, bool isActive) {
    return Container(
        height: height,
        width: 28,
        decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF1E6091)
                : const Color(0xFFDBEAFE),
            borderRadius: BorderRadius.circular(6)));
  }

  Widget _buildCategoryCard(String title, String price, IconData icon) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12, bottom: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200, width: 1.5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF1E6091), size: 20),
          const Spacer(),
          Text(title,
              style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
          Text(price,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E3A8A))),
        ],
      ),
    );
  }

  Widget _buildTransaction(String name, String details, String price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFFF1F5F9),
                    child:
                        Icon(Icons.person_outline, color: Colors.grey)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black87)),
                      const SizedBox(height: 2),
                      Text(details,
                          style: TextStyle(
                              color: Colors.grey.shade400, fontSize: 11)),
                    ],
                  ),
                ),
                Text(price,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E6091),
                        fontSize: 14)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(
      BuildContext context, PharmacistController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavIcon(Icons.home_outlined, 'Home', false,
              () => controller.goToHome(context)),
          _buildNavIcon(
              Icons.bar_chart_rounded, 'Analysis', true, () {}),
          _buildNavIcon(Icons.person_outline, 'Profile', false,
              () => controller.goBack(context)),
        ],
      ),
    );
  }

  Widget _buildNavIcon(
      IconData icon, String label, bool isActive, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: isActive
              ? BoxDecoration(
                  color: const Color(0xFF1E6091),
                  borderRadius: BorderRadius.circular(20))
              : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  color: isActive ? Colors.white : Colors.grey),
              const SizedBox(height: 2),
              Text(label,
                  style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey,
                      fontSize: 11,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}
