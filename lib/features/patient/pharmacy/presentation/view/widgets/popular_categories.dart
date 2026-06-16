import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class PopularCategories extends StatelessWidget {
  PopularCategories({super.key});

  final List<Map<String, dynamic>> categories = [
    {
      'title': 'Masks',
      'icon': const Icon(Icons.masks, color: Colors.blue),
      'color': const Color(0xFFE3F2FD),
    },
    {
      'title': 'Handwash',
      'icon': const Icon(Icons.clean_hands, color: Colors.indigo),
      'color': const Color(0xFFE8EAF6),
    },
    {
      'title': 'Skin Care',
      'icon': const Icon(Icons.face_retouching_natural, color: Colors.green),
      'color': const Color(0xFFE8F5E9),
    },
    {
      'title': 'Vitamins',
      'icon': const Icon(Icons.medication, color: Colors.orange),
      'color': const Color(0xFFFFF3E0),
    },
    {
      'title': 'Supplies',
      'icon': const Icon(Icons.medical_services, color: Colors.purple),
      'color': const Color(0xFFF3E5F5),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          return GestureDetector(
            onTap: () => GoRouter.of(context).pushNamed(
              AppRoutes.categoryProducts,
              extra: item['title'] as String,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: item['color'] as Color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: item['icon'] as Widget),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['title'] as String,
                    style: const TextStyle(
                      color: AppColors.primarycolor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
