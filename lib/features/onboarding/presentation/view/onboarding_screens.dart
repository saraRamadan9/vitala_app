import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';


class OnboardingModel {
  final String image;
  final String title;
  final String subtitle;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      image: "assets/doctor.png",
      title: "Find Your Specialist",
      subtitle: "Book appointments with top doctors",
    ),
    OnboardingModel(
      image: "assets/image 1.png",
      title: "Search Pharmacy",
      subtitle: "Find nearby pharmacies and medicines",
    ),
    OnboardingModel(
      image: "assets/image 2.png",
      title: "Get Connected",
      subtitle: "Stay connected with healthcare providers",
    ),
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void handleNext() {
    if (currentIndex == pages.length - 1) {
      context.go('/selection_screen');
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void handleSkip() {
    context.go('/selection_screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    return buildPage(pages[index]);
                  },
                ),
              ),

              buildIndicator(),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: PrimaryButtonWidget(
                  onpress: handleNext,
                  textcolor: AppColors.primarycolor,
                  buttontext: currentIndex == pages.length - 1
                      ? "Get Started"
                      : "Next",
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),

          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: handleSkip,
              child: Text("Skip", style: AppStyle.secandrtstyle),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPage(OnboardingModel model) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(model.image),
        const SizedBox(height: 20),
        Text(model.title, style: AppStyle.primarystyle),
        const SizedBox(height: 10),
        Text(
          model.subtitle,
          textAlign: TextAlign.center,
          style: AppStyle.secandrtstyle,
        ),
      ],
    );
  }

  Widget buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pages.length, (index) {
        final isActive = currentIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          width: isActive ? 12 : 8,
          height: isActive ? 12 : 8,
          decoration: BoxDecoration(
            color: isActive ? Colors.blue : Colors.grey,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
