import 'package:vitala_app/features/patient/wallet/services/wallet_service.dart';
import '../models/transaction_model.dart';

class WalletController {
  Stream<double> get balanceStream => WalletService.balanceStream;
  Stream<List<TransactionModel>> get transactionsStream => WalletService.transactionsStream;

  Future<void> onAddMoney(double amount) async {
    await WalletService.addMoney(amount);
  }

  Future<bool> onSendMoney({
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

  /// Used by Pharmacy / Labs checkout flows to pay with wallet balance.
  /// Returns false if balance is insufficient — caller should show an error.
  Future<bool> payForOrder({
    required double amount,
    required String reason,
    required String category,
    String? referenceId,
  }) async {
    return await WalletService.payForOrder(
      amount: amount,
      reason: reason,
      category: category,
      referenceId: referenceId,
    );
  }

  /// One-off balance fetch (no stream) — handy before showing a payment screen.
  Future<double> getBalanceOnce() => WalletService.getBalanceOnce();
}
