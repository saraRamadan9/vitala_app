import 'package:vitala_app/features/patient/wallet/controller/wallet_controller.dart';
import 'package:vitala_app/features/patient/rewards/service/rewards_service.dart';
import 'package:vitala_app/features/patient/rewards/model/reward_model.dart';

enum OrderType {
  lab,
  pharmacy,
}

class PaymentController {
  // Wallet is the only method that's actually wired up to move real money
  // today, so it's the sensible default. "Card" stays selectable in the UI
  // as a visible placeholder but is blocked until a real gateway is added —
  // see payment_view.dart.
  String selectedMethod = "Wallet";

  final WalletController _walletController = WalletController();

  void changeMethod(String value) {
    selectedMethod = value;
  }

  String generateBookingId(OrderType type) {
    final id = DateTime.now().millisecondsSinceEpoch.toString().substring(6);

    return type == OrderType.lab ? "LC$id" : "PH$id";
  }

  String getTitle(OrderType type) {
    return type == OrderType.lab ? "Lab Payment" : "Pharmacy Payment";
  }

  String getMessage(OrderType type) {
    return type == OrderType.lab
        ? "Lab payment is processed securely."
        : "Pharmacy order will be confirmed after payment.";
  }

  String getReason(OrderType type) {
    return type == OrderType.lab ? "Lab Booking" : "Pharmacy Order";
  }

  String getCategory(OrderType type) {
    return type == OrderType.lab ? "Lab" : "Pharmacy";
  }

  RewardCategory _rewardCategory(OrderType type) {
    return type == OrderType.lab ? RewardCategory.lab : RewardCategory.pharmacy;
  }

  /// Looks up any unused points-discount voucher (from Rewards → "20%
  /// Pharmacy Discount" / "Free Lab Test" etc.) that applies to this order
  /// type, so the payment screen can offer it at checkout.
  Future<RewardVoucher?> getActiveVoucher(OrderType type) {
    return RewardsService.getActiveVoucher(_rewardCategory(type));
  }

  /// Marks a points-discount voucher as spent. Only call this AFTER the
  /// payment that used it has actually succeeded.
  Future<void> markVoucherUsed(String voucherId) {
    return RewardsService.markVoucherUsed(voucherId);
  }

  /// Charges [amount] from the current user's wallet for this order/booking.
  /// If a 100%-off voucher already brought [amount] down to 0, there's
  /// nothing to charge — return success immediately instead of calling the
  /// wallet (which treats a zero/negative amount as an invalid request).
  /// Otherwise returns true if the wallet had enough balance and the
  /// deduction succeeded; false if balance was insufficient (caller should
  /// show an "Insufficient balance" message and NOT proceed to confirmation).
  Future<bool> payWithWallet({
    required OrderType type,
    required double amount,
    required String referenceId,
  }) async {
    if (amount <= 0) return true;

    return await _walletController.payForOrder(
      amount: amount,
      reason: getReason(type),
      category: getCategory(type),
      referenceId: referenceId,
    );
  }

  /// One-off balance check, useful to show the user their balance
  /// before they hit "Confirm Payment" with the Wallet method.
  Future<double> getWalletBalance() => _walletController.getBalanceOnce();
}
