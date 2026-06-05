import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_bottom_nav.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/daily_essentialcontroller.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/popular_categories.dart';

class Pharmacyhome extends StatefulWidget {
  const Pharmacyhome({super.key});

  @override
  State<Pharmacyhome> createState() => _PharmacyhomeState();
}

class _PharmacyhomeState extends State<Pharmacyhome> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.primarycolor,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextField(
              fillColor: const Color(0xffF1F5F9),
              controller: searchController,
              label: "",
              prefixIcon: const Icon(Icons.search_outlined),
              hinttext: "Search medicine, masks, vitamins",
              fontSize: 16,
            ),

            const SizedBox(height: 18),

            Container(
              width: 369,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: const Color(0xFFC6EFFF),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Can't find your medicine?",
                    style: TextStyle(color: AppColors.blue, fontSize: 16),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: const Alignment(1.4, 0),
                          child: PrimaryButtonWidget(
                            onpress: () {
                              GoRouter.of(context).pushNamed(AppRoutes.requestmedicine);
                            },
                            buttonColor: AppColors.blue,
                            width: 169,
                            height: 44,
                            textcolor: Colors.white,
                            fontsize: 16,
                            buttontext: "Request it here",
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          'assets/medicinepharmacy.png',
                          width: 120,
                          height: 120,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 19),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular Categories",
                  style: TextStyle(
                    color: AppColors.primarycolor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: null,
                  child: Text(
                    "View All",
                    style: TextStyle(color: AppColors.blue),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 19),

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