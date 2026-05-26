import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      appBar: AppBar(
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        leading: const CustomBackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                Image.asset('assets/Illustration Placeholder.png'),

                const SizedBox(height: 38),

                Text(
                  'Forgot Password?',
                  style: AppStyle.primarystyle,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 24),

                Text(
                  "Enter your email address to reset your password. We'll send you a link to get back into your account",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: AppColors.blue),
                ),

                const SizedBox(height: 38),

                CustomTextField(
                  label: '',
                  hinttext: "name@vitala.com",
                  fontSize: 16,
                  controller: TextEditingController(),
                  prefixIcon: const Icon(
                    Icons.mail_outlined,
                    color: Color(0xff94A3B8),
                  ),
                ),

                const SizedBox(height: 60),

                PrimaryButtonWidget(
                  buttontext: "Reset Password",
                  onpress: () {
                    GoRouter.of(context).pushNamed(AppRoutes.createpassword);
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
