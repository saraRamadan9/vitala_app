import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/daily_essentials.dart.dart';

class DailyEssentialsView extends StatelessWidget {
  DailyEssentialsView({super.key});

  final List<Map<String, dynamic>> essentials = [
    {
      "imageUrl": "https://via.placeholder.com/300x200/2196F3/FFFFFF?text=Panadol",
      "name": "Panadol Advance",
      "subtitle": "500mg",
      "price": "15.00 EGP",
      "rating": 4.8,
    },
    {
      "imageUrl": "https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Vitamin",
      "name": "Vitamin D3",
      "subtitle": "1000 IU",
      "price": "45.00 EGP",
      "rating": 4.9,
    },
    {
      "imageUrl": "https://via.placeholder.com/300x200/FF9800/FFFFFF?text=Mask",
      "name": "Face Mask",
      "subtitle": "50 Pieces",
      "price": "35.00 EGP",
      "rating": 4.5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Daily Essentials",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 215, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: essentials.length,
            itemBuilder: (context, index) {
              final item = essentials[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: EssentialsCard(
                  imageUrl: item["imageUrl"],
                  name: item["name"],
                  subtitle: item["subtitle"],
                  price: item["price"],
                  rating: item["rating"],
                  onTap: () {
                    print("Card Clicked: ${item['name']}");
                    GoRouter.of(context).pushNamed(
                      AppRoutes.productDetails,
                      extra: {
                        'imageUrl': item["imageUrl"],
                        'productName': item["name"],
                        'productSubtitle': item["subtitle"],
                        'price': item["price"],
                        'rating': item["rating"],
                      },
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}