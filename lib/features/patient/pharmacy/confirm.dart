import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/rewards/service/rewards_service.dart';
import 'package:vitala_app/features/patient/rewards/model/reward_model.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/cart_service.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/pharmacyhome.dart';

class OrderConfirmationView extends StatefulWidget {
  const OrderConfirmationView({super.key});

  @override
  State<OrderConfirmationView> createState() => _OrderConfirmationViewState();
}

class _OrderConfirmationViewState extends State<OrderConfirmationView> {
  int _earnedPoints = 0;
  bool _pointsAdded = false;

  @override
  void initState() {
    super.initState();
    // Clear the cart now that the order is confirmed and paid.
    CartService.instance.clear();
    _addPoints();
  }

  Future<void> _addPoints() async {
    await RewardsService.addPoints(
      category: RewardCategory.pharmacy,
      label: 'Pharmacy Order',
    );
    if (!mounted) return;
    setState(() {
      _earnedPoints = RewardsConfig.pharmacyPoints;
      _pointsAdded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A8A).withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Color(0xFF1E3A8A),
                  size: 70,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Thank You!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your order has been placed successfully.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              // ── Points earned banner ──────────────────────────────────
              if (_pointsAdded) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3A8A).withOpacity(0.07),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                        color: const Color(0xFF1E3A8A).withOpacity(0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.stars_rounded,
                          color: Color(0xFF1E3A8A), size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '+$_earnedPoints Points earned!',
                        style: const TextStyle(
                          color: Color(0xFF1E3A8A),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 40),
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
                  onPressed: () {
                    GoRouter.of(context).goNamed(AppRoutes.home);
                  },
                  child: const Text(
                    "Back to Home",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF1E3A8A), width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const Pharmacyhome()),
                      (route) => route.isFirst,
                    );
                  },
                  child: const Text(
                    "Continue Shopping",
                    style: TextStyle(
                      color: Color(0xFF1E3A8A),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
