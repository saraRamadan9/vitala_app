import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class SeeAllPage extends StatelessWidget {
  const SeeAllPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primarycolor,
        title: const Text("All Tests",
            style: TextStyle(color: Colors.white, fontSize: 22)),
        leading: const CustomBackButton(color: Colors.white),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF8F9FB),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 8, 
        itemBuilder: (context, index) {
          final tests = [
            {"title": "CBC", "sub": "Complete Blood Count", "price": "\$25", "color": Colors.red},
            {"title": "Vitamin D", "sub": "Vitamin D Test", "price": "\$45", "color": Colors.amber},
            {"title": "Iron", "sub": "Iron Levels", "price": "\$30", "color": Colors.orange},
            {"title": "Calcium", "sub": "Calcium Test", "price": "\$20", "color": Colors.green},
            {"title": "Blood Sugar", "sub": "Glucose Test", "price": "\$15", "color": Colors.blue},
            {"title": "Thyroid", "sub": "TSH Test", "price": "\$35", "color": Colors.purple},
            {"title": "Cholesterol", "sub": "Lipid Profile", "price": "\$40", "color": Colors.pink},
            {"title": "Liver Function", "sub": "LFT Test", "price": "\$50", "color": Colors.teal},
          ];

          final test = tests[index];

          return TestListTile(
            title: test['title'] as String,
            sub: test['sub'] as String,
            price: test['price'] as String,
            iconColor: test['color'] as Color,
          );
        },
      ),
    );
  }
}

// ====================== TestListTile ======================
class TestListTile extends StatelessWidget {
  final String title;
  final String sub;
  final String price;
  final Color iconColor;

  const TestListTile({
    super.key,
    required this.title,
    required this.sub,
    required this.price,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(
          AppRoutes.testDetails,
          extra: {
            'title': title,
            'sub': sub,
            'price': price,
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(Icons.biotech, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16.5),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub,
                    style: const TextStyle(color: Colors.grey, fontSize: 13.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xFF4267B2),
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Color(0xFF4267B2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}