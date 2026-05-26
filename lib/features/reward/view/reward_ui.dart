import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventory Health',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A3A8C)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const InventoryHealthScreen(),
    );
  }
}

class InventoryHealthScreen extends StatefulWidget {
  const InventoryHealthScreen({super.key});

  @override
  State<InventoryHealthScreen> createState() => _InventoryHealthScreenState();
}

class _InventoryHealthScreenState extends State<InventoryHealthScreen> {
  int _selectedNav = 2; // ALERTS selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Row(
            children: const [
              Icon(Icons.inventory_2_outlined,
                  color: Color(0xFF1A3A8C), size: 20),
            ],
          ),
        ),
        title: const Text(
          'Inventory Health',
          style: TextStyle(
            color: Color(0xFF1A3A8C),
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1A3A8C),
              child:
                  const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Expiring Soon ──────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Expiring Soon',
                  style: TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'PRIORITY VIEW',
                    style: TextStyle(
                      color: Color(0xFF1A3A8C),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Lipitor card
            _ExpiringCard(
              name: 'Lipitor',
              subtitle: 'Atorvastatin Calcium',
              daysLeft: 12,
              lotNumber: '#LP-99201-X',
              quantity: '450 Units',
              isUrgent: true,
            ),
            const SizedBox(height: 10),

            // Zoloft card
            _ExpiringCard(
              name: 'Zoloft',
              subtitle: 'Sertraline HCI',
              daysLeft: 28,
              lotNumber: '#ZF-81144-A',
              quantity: '120 Units',
              isUrgent: false,
            ),
            const SizedBox(height: 22),

            // ── Critical Low Stock ─────────────────────────────────
            Row(
              children: const [
                Icon(Icons.warning_amber_rounded,
                    color: Colors.orange, size: 20),
                SizedBox(width: 6),
                Text(
                  'Critical Low Stock',
                  style: TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            _CriticalStockCard(
              icon: Icons.water_drop_outlined,
              iconColor: const Color(0xFF1A3A8C),
              name: 'Insulin',
              subtitle: 'Glargine 100 units/mL • 5 units left',
            ),
            const SizedBox(height: 10),

            _CriticalStockCard(
              icon: Icons.medication_outlined,
              iconColor: const Color(0xFF1A3A8C),
              name: 'Amoxicillin',
              subtitle: '500mg Capsules • 12 units left',
            ),
            const SizedBox(height: 10),

            _CriticalStockCard(
              icon: Icons.inventory_2_outlined,
              iconColor: const Color(0xFF1A3A8C),
              name: 'Metformin',
              subtitle: '850mg Tablets • 20 units left',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1A3A8C),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedNav,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        onTap: (i) => setState(() => _selectedNav = i),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'HOME',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            activeIcon: Icon(Icons.inventory_2),
            label: 'INVENTORY',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            activeIcon: const Icon(Icons.notifications),
            label: 'ALERTS',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'PROFILE',
          ),
        ],
      ),
    );
  }
}

// ── Expiring Card ──────────────────────────────────────────────────────────

class _ExpiringCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final int daysLeft;
  final String lotNumber;
  final String quantity;
  final bool isUrgent;

  const _ExpiringCard({
    required this.name,
    required this.subtitle,
    required this.daysLeft,
    required this.lotNumber,
    required this.quantity,
    required this.isUrgent,
  });

  @override
  Widget build(BuildContext context) {
    final badgeColor =
        isUrgent ? const Color(0xFFFFECEC) : const Color(0xFFFFF3E0);
    final badgeTextColor =
        isUrgent ? Colors.red : const Color(0xFFE07B00);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(
            color: isUrgent ? Colors.red : const Color(0xFF1A3A8C),
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name row + badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Color(0xFF1A1A2E),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.access_time,
                          color: badgeTextColor, size: 13),
                      const SizedBox(width: 4),
                      Text(
                        '$daysLeft Days',
                        style: TextStyle(
                          color: badgeTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: Colors.grey.shade100, height: 1),
            const SizedBox(height: 10),

            // Lot + Quantity
            Row(
              children: [
                Expanded(
                  child: _metaCol('LOT NUMBER', lotNumber),
                ),
                Expanded(
                  child: _metaCol('QUANTITY', quantity),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaCol(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF999999),
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ── Critical Stock Card ────────────────────────────────────────────────────

class _CriticalStockCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String name;
  final String subtitle;

  const _CriticalStockCard({
    required this.icon,
    required this.iconColor,
    required this.name,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon circle
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // HIGH PRIORITY badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFECEC),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'HIGH PRIORITY',
              style: TextStyle(
                color: Colors.red,
                fontSize: 9,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}