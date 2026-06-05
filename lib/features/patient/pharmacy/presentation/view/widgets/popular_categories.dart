import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';

class PopularCategories extends StatelessWidget {
  PopularCategories({super.key});

  final List<Map<String, dynamic>> categories = [
    {
      "title": "Masks",
      "icon": const Icon(Icons.masks, color: Colors.blue),
      "color": const Color(0xFFE3F2FD),
      "route": '/ProductSection',
    },
    {
      "title": "Handwash",
      "icon": const Icon(Icons.clean_hands, color: Colors.indigo),
      "color": const Color(0xFFE8EAF6),
      "route": '/ProductSection',
    },
    {
      "title": "Skin Care",
      "icon": const Icon(Icons.face_retouching_natural, color: Colors.green),
      "color": const Color(0xFFE8F5E9),
      "route": '/ProductSection',
    },
    {
      "title": "Vitamins",
      "icon": const Icon(Icons.medication, color: Colors.orange),
      "color": const Color(0xFFFFF3E0),
      "route": '/ProductSection',
    },
    {
      "title": "Supplies",
      "icon": const Icon(Icons.medical_services, color: Colors.purple),
      "color": const Color(0xFFF3E5F5),
      "route": '/ProductSection',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];

          return GestureDetector(
            onTap: () {
              context.push(item["route"]);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: item["color"],
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: item["icon"]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item["title"],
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