import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class RoleModel {
  final String title;
  final String image;
  final String subtitle;

  const RoleModel({
    required this.title,
    required this.image,
    required this.subtitle,
  });
}

class RoleSelectionScreen extends StatelessWidget {
  RoleSelectionScreen({super.key});

  final List<RoleModel> roles = const [
    RoleModel(
      title: "Patient",
      image: "assets/Overlay.png",
      subtitle: "Health records",
    ),
    RoleModel(
      title: "Doctor",
      image: "assets/Overlay (2).png",
      subtitle: "Manage patients",
    ),
    RoleModel(
      title: "Pharmacist",
      image: "assets/Overlay (4).png",
      subtitle: "Dispense meds",
    ),
    RoleModel(
      title: "Admin",
      image: "assets/Overlay (1).png",
      subtitle: "Management",
    ),
  ];

  void goToRegister(BuildContext context, RoleModel role) {
    context.pushNamed(AppRoutes.register, extra: role.title);
  }

  Widget buildCard(RoleModel role, BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => goToRegister(context, role),
        child: Container(
          height: 180,
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primarycolor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(role.image, height: 40, width: 40),
              ),
              const SizedBox(height: 10),
              Text(
                role.title,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                role.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget row(List<RoleModel> items, BuildContext context) {
    return Row(children: items.map((e) => buildCard(e, context)).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secandarycolor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Vitala",
              style: TextStyle(color: AppColors.primarycolor, fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text(
              "Welcome",
              style: TextStyle(color: AppColors.primarycolor, fontSize: 36,fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),

            const Text(
              "Select your role to continue",
              style: TextStyle(color: AppColors.primarycolor, fontSize: 20,),
            ),
            const SizedBox(height: 40),

            row([roles[0], roles[1]], context),
            const SizedBox(height: 10),
            row([roles[2], roles[3]], context),
          ],
        ),
      ),
    );
  }
}
