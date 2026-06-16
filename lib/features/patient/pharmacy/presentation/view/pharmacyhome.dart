import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_bottom_nav.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/daily_essentialcontroller.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/popular_categories.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/search_field.dart';

class Pharmacyhome extends StatelessWidget {
  const Pharmacyhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Pharmacy",
          style: TextStyle(
            color: AppColors.primarycolor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => GoRouter.of(context).pushNamed(AppRoutes.cardview),
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.primarycolor,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Search bar (navigates to search screen) ──────────────────
            const PharmacySearchField(),

            const SizedBox(height: 16),

            // ── "Can't find your medicine?" banner ───────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color(0xFFC6EFFF),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 0, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Can't find\nyour medicine?",
                              style: TextStyle(
                                  color: AppColors.blue,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 12),
                            PrimaryButtonWidget(
                              onpress: () => GoRouter.of(context)
                                  .pushNamed(AppRoutes.requestmedicine),
                              buttonColor: AppColors.blue,
                              width: 150,
                              height: 44,
                              textcolor: Colors.white,
                              fontsize: 14,
                              buttontext: "Request it here",
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Banner image
                    ClipRRect(
                      borderRadius: const BorderRadius.horizontal(
                          right: Radius.circular(20)),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=240&h=160&fit=crop',
                        width: 130,
                        height: 130,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 130,
                          height: 130,
                          color: const Color(0xFFB0DEF5),
                          child: const Icon(Icons.medication,
                              size: 48, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Popular Categories header ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Popular Categories",
                    style: TextStyle(
                      color: AppColors.primarycolor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "View All",
                      style: TextStyle(color: AppColors.blue),
                    ),
                  ),
                ],
              ),
            ),

            PopularCategories(),

            const SizedBox(height: 24),

            DailyEssentialsView(),

            const SizedBox(height: 20),
          ],
        ),
      ),

      bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
    );
  }
}
