import 'package:vitala_app/features/patient/wallet/services/wallet_service.dart';

class SendMoneyController {
  String? validate({
    required String amountText,
    required String? selectedContact,
    required double currentBalance,
  }) {
    final amount = double.tryParse(amountText);

    if (amount == null || amount <= 0) {
      return "Please enter a valid amount";
    }
    if (selectedContact == null || selectedContact.isEmpty) {
      return "Please select a recipient";
    }
    if (amount > currentBalance) {
      return "Insufficient balance";
    }

    return null;
  }

  Future<bool> send({
    required String receiver,
    required double amount,
    required String category,
  }) async {
    return await WalletService.pay(
      receiver: receiver,
      amount: amount,
      category: category,
    );
  }
}