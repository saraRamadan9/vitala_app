import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/patient/labs/view/see_page.dart';
import 'package:vitala_app/features/patient/labs/view/test_card.dart';

class HomeLab extends StatefulWidget {
  const HomeLab({super.key});

  @override
  State<HomeLab> createState() => _HomeLabState();
}

class _HomeLabState extends State<HomeLab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Labs",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primarycolor,
        leading: const CustomBackButton(color: Colors.white),
      ),
      backgroundColor: AppColors.secandarycolor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: AppColors.primarycolor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: CustomTextField(
                  label: "",
                  hinttext: "Search for tests or packages",
                  hintColor: Colors.grey,
                  fontSize: 16,
                  prefixIcon: const Icon(Icons.search),
                  controller: TextEditingController(),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0E6FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Stay Healthy\nStay Happy",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4B2E9E),
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Get up to 20% OFF\non blood tests",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.biotech,
                            size: 70,
                            color: Color(0xFF4B2E9E),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Popular Tests",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SeeAllPage(),
                              ),
                            );
                          },
                          child: const Text("See All"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 50),

                    SizedBox(
                      height: 220,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          TestCard(
                            title: "CBC",
                            sub: "Complete Blood Count",
                            price: "\$25",
                            iconColor: Colors.red,
                          ),
                          TestCard(
                            title: "Vitamin D",
                            sub: "Vitamin D Test",
                            price: "\$45",
                            iconColor: Colors.amber,
                          ),
                          TestCard(
                            title: "Iron",
                            sub: "Iron Levels",
                            price: "\$30",
                            iconColor: Colors.orange,
                          ),
                          TestCard(
                            title: "Calcium",
                            sub: "Calcium Test",
                            price: "\$20",
                            iconColor: Colors.green,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}