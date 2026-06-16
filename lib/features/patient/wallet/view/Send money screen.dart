import 'package:flutter/material.dart';
import 'package:vitala_app/features/patient/wallet/controller/send_money_controller.dart';
import 'Transactions screen.dart';

class SendMoneyScreen extends StatefulWidget {
  final double currentBalance;

  const SendMoneyScreen({super.key, required this.currentBalance});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final SendMoneyController controller = SendMoneyController();
  final TextEditingController amountController = TextEditingController(text: "500.00");

  String? selectedContact;
  String selectedCategory = "Pharmacy";
  bool isLoading = false;
  String errorMsg = "";

  final List<Map<String, dynamic>> contacts = [
    {
      "name": "Lab",
      "icon": Icons.science_outlined,
      "color": const Color(0xFF1E2A8C)
    },
    {
      "name": "Pharmacy",
      "icon": Icons.local_pharmacy_outlined,
      "color": const Color(0xFF2E7D32)
    },
  ];

  Future<void> _sendMoney() async {
    final amount = double.tryParse(amountController.text);

    final error = controller.validate(
      amountText: amountController.text,
      selectedContact: selectedContact,
      currentBalance: widget.currentBalance,
    );

    if (error != null) {
      setState(() => errorMsg = error);
      return;
    }

    setState(() {
      errorMsg = "";
      isLoading = true;
    });

    final success = await controller.send(
      receiver: selectedContact!,
      amount: amount!,
      category: selectedCategory,
    );

    setState(() => isLoading = false);

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SuccessScreen(
            amount: amount,
            receiver: selectedContact!,
            category: selectedCategory,
            onDone: () {
              Navigator.pop(context); // Close Send Money Screen
              Navigator.pop(context); // Return to Wallet Screen
            },
          ),
        ),
      );
    } else {
      setState(() => errorMsg = "Insufficient balance");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: _buildAppBar(context),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildBalanceCard(),
          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLabel("Recent Contacts"),
            ],
          ),
          const SizedBox(height: 12),
          _buildContacts(),
          const SizedBox(height: 24),

          _buildLabel("Enter Amount"),
          const SizedBox(height: 8),
          _buildAmountField(),

          if (errorMsg.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(errorMsg,
                style: const TextStyle(color: Color(0xFFE53935), fontSize: 13)),
          ],

          const SizedBox(height: 32),
          _buildSendButton(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF5F6FA),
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
      title: const Text("Send Money",
          style: TextStyle(
              color: Color(0xFF1A1A2E),
              fontWeight: FontWeight.bold,
              fontSize: 17)),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E2A8C), Color(0xFF3949AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Available Balance",
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 4),
              Text(
                "${widget.currentBalance.toStringAsFixed(0)} EGP",
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.account_balance_wallet_outlined,
                color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(text,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF444466)));
  }

  Widget _buildContacts() {
    return Row(
      children: contacts.map((c) {
        final isSelected = selectedContact == c["name"];

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedContact = c["name"];
                });
              },
              child: Column(
                children: [
                  Container(
                    height: 85,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: (c["color"] as Color).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(18),
                      border: isSelected
                          ? Border.all(color: c["color"] as Color, width: 2)
                          : null,
                    ),
                    child: Icon(
                      c["icon"] as IconData,
                      color: c["color"] as Color,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    c["name"],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: const Color(0xFF444466),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAmountField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: TextField(
        controller: amountController,
        keyboardType: TextInputType.number,
        style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E)),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(16),
          border: InputBorder.none,
          suffixText: "EGP",
          suffixStyle: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildSendButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: isLoading ? null : _sendMoney,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2A8C),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          shadowColor: const Color(0xFF1E2A8C).withOpacity(0.4),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2.5))
            : const Text("Send",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
      ),
    );
  }
}

// ====================== SUCCESS SCREEN ======================

class SuccessScreen extends StatelessWidget {
  final double amount;
  final String receiver;
  final String category;
  final VoidCallback onDone;

  const SuccessScreen({
    super.key,
    required this.amount,
    required this.receiver,
    required this.category,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded,
                    color: Colors.white, size: 50),
              ),
              const SizedBox(height: 24),
              const Text("Money Sent Successfully!",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E))),
              const SizedBox(height: 8),
              Text(
                "${amount.toStringAsFixed(2)} EGP",
                style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2A8C)),
              ),
              const SizedBox(height: 6),
              Text("has been sent to $receiver",
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF888AAA))),
              const SizedBox(height: 32),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _detailRow("Recipient", receiver),
                    const SizedBox(height: 12),
                    _detailRow("Category", category),
                    const SizedBox(height: 12),
                    _detailRow("Date & Time", _getCurrentDateTime()),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: onDone,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E2A8C),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text("Done",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TransactionsScreen(),
                    ),
                  );
                },
                child: const Text("View Transaction",
                    style: TextStyle(
                        color: Color(0xFF1E2A8C),
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _getCurrentDateTime() {
    final now = DateTime.now();
    return "${now.day.toString().padLeft(2, '0')} ${_monthName(now.month)}, ${now.year} "
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} "
        "${now.hour >= 12 ? 'PM' : 'AM'}";
  }

  String _monthName(int month) {
    const months = ["", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return months[month];
  }

  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF888AAA))),
        Text(value,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A2E))),
      ],
    );
  }
}