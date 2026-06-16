import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/features/patient/wallet/controller/wallet_controller.dart';
import 'package:vitala_app/features/patient/wallet/models/transaction_model.dart';
import 'Add money screen.dart';
import 'Send money screen.dart';
import 'Transactions screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final WalletController controller = WalletController();

  String get _displayName {
    final user = FirebaseAuth.instance.currentUser;
    return user?.displayName ??
        user?.email?.split('@').first ??
        'User';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: StreamBuilder<double>(
          stream: controller.balanceStream,
          builder: (context, balanceSnapshot) {
            final balance = balanceSnapshot.data ?? 0.0;
            return ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildHeader(balance),
                _buildActionButtons(context, balance),
                _buildRecentTransactions(context),
              ],
            );
          },
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────

  Widget _buildHeader(double balance) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFF1E2A8C),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
  if (GoRouter.of(context).canPop()) {
    GoRouter.of(context).pop();
  } else {
    GoRouter.of(context).go('/home');
  }
},
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // ✅ Dynamic name
                  Text(
                    _displayName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.notifications_outlined,
                  color: Colors.white, size: 26),
            ],
          ),
          const SizedBox(height: 20),
          const Text("Account Balance",
              style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            "${balance.toStringAsFixed(0)} EGP",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text("Account No: 734 ****8666",
              style: TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      ),
    );
  }

  // ── Action Buttons ────────────────────────────────────────────────────────

  Widget _buildActionButtons(BuildContext context, double balance) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: _actionBtn(
              label: "Add Money",
              icon: Icons.add_rounded,
              onTap: () async {
                final result = await Navigator.push<double>(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AddMoneyScreen(currentBalance: balance),
                  ),
                );
                if (result != null) {
                  await controller.onAddMoney(result);
                }
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _actionBtn(
              label: "Send Money",
              icon: Icons.send_rounded,
              outlined: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SendMoneyScreen(currentBalance: balance),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    bool outlined = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: outlined ? Colors.white : const Color(0xFF1E2A8C),
          borderRadius: BorderRadius.circular(14),
          border: outlined
              ? Border.all(color: const Color(0xFF1E2A8C), width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1E2A8C)
                  .withOpacity(outlined ? 0 : 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: outlined
                    ? const Color(0xFF1E2A8C)
                    : Colors.white,
                size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: outlined
                    ? const Color(0xFF1E2A8C)
                    : Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Recent Transactions ───────────────────────────────────────────────────

  Widget _buildRecentTransactions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Recent Transactions",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF1A1A2E))),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const TransactionsScreen()),
                ),
                child: const Text("See all",
                    style: TextStyle(
                        color: Color(0xFF1E2A8C),
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          StreamBuilder<List<TransactionModel>>(
            stream: controller.transactionsStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ));
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text("No transactions yet",
                        style: TextStyle(color: Colors.grey)),
                  ),
                );
              }
              final recent = snapshot.data!.take(4).toList();
              return Column(
                children: recent.map((tx) => _buildTxRow(tx)).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTxRow(TransactionModel tx) {
    final color = tx.isIncoming
        ? const Color(0xFF2E7D32)
        : const Color(0xFFE53935);
    final bgColor = tx.isIncoming
        ? const Color(0xFFE8F5E9)
        : const Color(0xFFFFEBEE);
    final icon = tx.type == TransactionType.add
        ? Icons.arrow_downward_rounded
        : Icons.arrow_upward_rounded;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration:
                BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Color(0xFF1A1A2E))),
                const SizedBox(height: 3),
                Text(
                  "${tx.date.day}/${tx.date.month}/${tx.date.year}",
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF888AAA)),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(tx.formattedAmount,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: color)),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(tx.category ?? "Transfer",
                    style: TextStyle(fontSize: 10, color: color)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
