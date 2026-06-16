import 'package:flutter/material.dart';

class AddMoneyScreen extends StatefulWidget {
  final double currentBalance;

  const AddMoneyScreen({super.key, required this.currentBalance});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final _amountController = TextEditingController(text: "500.00");
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _nameController = TextEditingController();


  bool isLoading = false;

  void _addMoney() {
    final amount = double.tryParse(_amountController.text);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid amount")),
      );
      return;
    }

    if (_cardNumberController.text.replaceAll(" ", "").length != 16) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Card number must be 16 digits")),
      );
      return;
    }

    if (_cvvController.text.length != 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("CVV must be 3 digits")),
      );
      return;
    }

    final expiryText = _expiryController.text.trim();

//  MM/YY
    final regex = RegExp(r'^\d{1,2}/\d{2}$');

    if (!regex.hasMatch(expiryText)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Expiry must be MM/YY")),
      );
      return;
    }

    final parts = expiryText.split("/");
    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]);

    if (month < 1 || month > 12) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid month")),
      );
      return;
    }

    final fullYear = 2000 + year;


    if (fullYear < 2026 || (fullYear == 2026 && month < 7)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Expiry must be July 2026 or later")),
      );
      return;
    }

    final name = _nameController.text.trim();

    final words = name.split(RegExp(r"\s+"));

    bool isAllLetters = RegExp(r"^[a-zA-Z\s]+$").hasMatch(name);

    bool isFourWords = words.length == 4;

    bool isCapitalized = words.every(
          (word) => word.isNotEmpty && word[0] == word[0].toUpperCase(),
    );

    if (!isAllLetters || !isFourWords || !isCapitalized) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Name must be 4 words and each word starts with capital letter"),
        ),
      );
      return;
    }




    setState(() => isLoading = true);

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context, amount);
    });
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
          _buildLabel("Enter Amount"),
          const SizedBox(height: 8),
          _buildAmountField(),
          const SizedBox(height: 20),
          _buildLabel("Credit / Debit Card Details"),
          const SizedBox(height: 12),
          _buildCardFields(),

          const SizedBox(height: 32),
          _buildAddButton(),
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
      title: const Text("Add Money",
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
              const Text("Current Balance",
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
              color: Colors.white.withValues(alpha: 0.15),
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

  Widget _buildAmountField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: TextField(
        controller: _amountController,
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


  Widget _buildCardFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel("Card Number"),
        const SizedBox(height: 8),
        _cardField(
          controller: _cardNumberController,
          hint: "XXXX XXXX XXXX XXXX",
          suffix: const Icon(Icons.credit_card, color: Color(0xFF1E2A8C), size: 20),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("Expiry / Validity"),
                  const SizedBox(height: 8),
                  _cardField(
                      controller: _expiryController, hint: "MM/YY"),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("CVV"),
                  const SizedBox(height: 8),
                  _cardField(
                    controller: _cvvController,
                    hint: "3 digits",
                    keyboardType: TextInputType.number,
                    obscure: true,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildLabel("Name on Card"),
        const SizedBox(height: 8),
        _cardField(controller: _nameController, hint: "Full Name"),
      ],
    );
  }

  Widget _cardField({
    required TextEditingController controller,
    required String hint,
    Widget? suffix,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscure,
        decoration: InputDecoration(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFFBBBBCC), fontSize: 13),
          suffixIcon: suffix,
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: isLoading ? null : _addMoney,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2A8C),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          shadowColor: const Color(0xFF1E2A8C).withValues(alpha: 0.4),
        ),
        child: isLoading
            ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
                color: Colors.white, strokeWidth: 2.5))
            : const Text("Add Money",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
      ),
    );
  }
}