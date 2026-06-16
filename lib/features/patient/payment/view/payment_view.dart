import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/payment/controller/payment_controller.dart';
import 'package:vitala_app/features/patient/rewards/model/reward_model.dart';
import 'package:vitala_app/features/patient/labs/view/confirmbook.dart';
import 'package:vitala_app/core/notifications/notification_service.dart';

class PaymentPage extends StatefulWidget {
  final DateTime? selectedDate;
  final String? selectedTime;
  final String? selectedAddress;
  final OrderType type;
  final double amount;

  /// اسم الدكتور أو المعمل — بيتبعت في الـ notification بعد نجاح الدفع
  final String? serviceName;

  const PaymentPage({
    super.key,
    this.selectedDate,
    this.selectedTime,
    this.selectedAddress,
    this.serviceName,
    required this.type,
    required this.amount,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final PaymentController controller = PaymentController();

  bool _isProcessing = false;
  bool _isLoading = true;

  double? _walletBalance;
  RewardVoucher? _voucher;
  bool _applyVoucher = true;

  @override
  void initState() {
    super.initState();
    _loadExtras();
  }

  /// يحوّل "11:00 AM" → [11, 0]، "01:00 PM" → [13, 0]
  List<int> _parseTime(String timeStr) {
    try {
      final clean = timeStr.trim().toUpperCase();
      final isPM = clean.contains('PM');
      final digits = clean.replaceAll(RegExp(r'[^0-9:]'), '');
      final parts = digits.split(':');
      int hour = int.parse(parts[0]);
      int minute = parts.length > 1 ? int.parse(parts[1]) : 0;
      if (isPM && hour != 12) hour += 12;
      if (!isPM && hour == 12) hour = 0;
      return [hour, minute];
    } catch (_) {
      return [0, 0];
    }
  }

  Future<void> _loadExtras() async {
    final balance = await controller.getWalletBalance();
    final voucher = await controller.getActiveVoucher(widget.type);

    if (!mounted) return;
    setState(() {
      _walletBalance = balance;
      _voucher = voucher;
      _isLoading = false;
    });
  }

  /// Final amount due after applying the points-discount voucher, if the
  /// user has one and kept it switched on. The discount only ever applies
  /// when paying with the Wallet — Cash on Delivery is settled in person,
  /// outside the app, so there's nothing here to discount against.
  double get _amountAfterDiscount {
    // الخصم بيشتغل بس مع الـ Wallet
    if (controller.selectedMethod != 'Wallet' || _voucher == null || !_applyVoucher) {
      return widget.amount;
    }
    final discounted = widget.amount * (1 - (_voucher!.discountPercent / 100));
    return discounted < 0 ? 0 : discounted;
  }

  Future<void> _onConfirmPayment() async {
    // ── Cash on Delivery → روح على صفحة الشيبنج ──
    if (controller.selectedMethod == 'Cash on Delivery') {
      GoRouter.of(context).pushNamed(AppRoutes.shippigaddress);
      return;
    }

    // ── Wallet → اخصم من الرصيد ──
    setState(() => _isProcessing = true);

    final bookingId = controller.generateBookingId(widget.type);
    final amountDue = _amountAfterDiscount;
    final voucherApplied = _voucher != null && _applyVoucher;

    final success = await controller.payWithWallet(
      type: widget.type,
      amount: amountDue,
      referenceId: bookingId,
    );

    // Only burn the voucher once the payment it discounted has actually
    // gone through — never on a failed/cancelled attempt.
    if (success && voucherApplied) {
      await controller.markVoucherUsed(_voucher!.id);
    }

    if (!mounted) return;
    setState(() => _isProcessing = false);

    if (success) {
      // ── إرسال notification بعد نجاح الدفع ──
      final name = widget.serviceName ?? (widget.type == OrderType.lab ? 'Lab' : 'Pharmacy');
      await NotificationService.showBookingSuccess(
        doctorName: name,
        time: widget.selectedTime ?? '',
      );

      // ── Schedule reminder لو في وقت موعد ──
      if (widget.selectedDate != null && widget.selectedTime != null) {
        final timeParts = _parseTime(widget.selectedTime!);
        final appointmentDateTime = DateTime(
          widget.selectedDate!.year,
          widget.selectedDate!.month,
          widget.selectedDate!.day,
          timeParts[0],
          timeParts[1],
        );
        await NotificationService.scheduleReminder(
          bookingId: int.tryParse(bookingId.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0,
          doctorName: name,
          appointmentDateTime: appointmentDateTime,
        );
      }

      if (!mounted) return;

      // Payment succeeded — navigate to the correct confirmation screen.
      if (widget.type == OrderType.lab) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => SuccessPage(
              bookingId: bookingId,
              date: widget.selectedDate != null
                  ? '${widget.selectedDate!.day}/${widget.selectedDate!.month}/${widget.selectedDate!.year}'
                  : '',
              time: widget.selectedTime ?? '',
              address: widget.selectedAddress ?? '',
              labName: name,
            ),
          ),
          (route) => route.isFirst,
        );
      } else {
        // Pharmacy → shared order confirmation screen.
        GoRouter.of(context).pushNamed(AppRoutes.orderConfirmation);
      }
    } else {
      // Not enough balance — send the user to top up, don't silently fail.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Insufficient wallet balance. Please top up."),
          backgroundColor: Colors.red,
        ),
      );
      GoRouter.of(context).pushNamed(AppRoutes.WalletScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          controller.getTitle(widget.type),
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Select Method",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  _buildWalletOption(),
                  const SizedBox(height: 10),
                  _buildCODOption(),

                  if (_voucher != null && controller.selectedMethod == 'Wallet') ...[
                    const SizedBox(height: 20),
                    _buildVoucherBanner(),
                  ],

                  // ── Show amount due, so it's clear what's being charged ──
                  const SizedBox(height: 20),
                  _buildAmountDue(),

                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.blue),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            controller.getMessage(widget.type),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: _isProcessing ? null : _onConfirmPayment,
                      child: _isProcessing
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2.5),
                            )
                          : Text(
                              controller.selectedMethod == 'Cash on Delivery'
                                  ? "Enter Delivery Address"
                                  : "Confirm Payment",
                              style: const TextStyle(color: Colors.white, fontSize: 16),
                            ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  // ── Wallet option — the real, working payment method ──
  // Shows the live balance right on the option so the user knows upfront
  // whether they can afford this order before tapping Confirm.
  Widget _buildWalletOption() {
    final bool isSelected = controller.selectedMethod == "Wallet";
    final balanceText = _walletBalance == null
        ? ''
        : '  •  Balance: ${_walletBalance!.toStringAsFixed(2)} EGP';

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.grey.shade300,
          width: isSelected ? 1.8 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: RadioListTile(
        value: "Wallet",
        groupValue: controller.selectedMethod,
        onChanged: (value) {
          setState(() => controller.changeMethod(value.toString()));
        },
        title: Row(
          children: [
            Icon(
              Icons.account_balance_wallet,
              color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: "Wallet",
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    TextSpan(
                      text: balanceText,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCODOption() {
    final bool isSelected = controller.selectedMethod == 'Cash on Delivery';
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.grey.shade300,
          width: isSelected ? 1.8 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: RadioListTile(
        value: 'Cash on Delivery',
        groupValue: controller.selectedMethod,
        onChanged: (value) {
          setState(() => controller.changeMethod(value.toString()));
        },
        title: Row(
          children: [
            Icon(Icons.money,
                color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey),
            const SizedBox(width: 10),
            Text(
              'Cash on Delivery',
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoucherBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A8A).withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E3A8A).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.stars_rounded, color: Color(0xFF1E3A8A)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '${_voucher!.rewardTitle} (${_voucher!.discountPercent.toStringAsFixed(0)}% off)',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E3A8A),
              ),
            ),
          ),
          Switch(
            value: _applyVoucher,
            onChanged: (v) => setState(() => _applyVoucher = v),
            activeColor: const Color(0xFF1E3A8A),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountDue() {
    final bool showDiscount = controller.selectedMethod == 'Wallet' && _voucher != null && _applyVoucher;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Amount Due",
              style: TextStyle(fontSize: 14, color: Colors.black54)),
          Row(
            children: [
              if (showDiscount)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    "${widget.amount.toStringAsFixed(2)} EGP",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade500,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ),
              Text(
                "${_amountAfterDiscount.toStringAsFixed(2)} EGP",
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E3A8A)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
