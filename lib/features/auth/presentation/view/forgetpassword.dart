import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/presentation/controller/forgot_password_view_model.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  final vm = ForgotPasswordViewModel();

  @override
  void dispose() {
    vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(
          color: AppColors.primarycolor,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: vm.formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),

                Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    color: AppColors.primarycolor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/Illustration Placeholder.png',
                      height: 85,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                const Text(
                  'Forgot Password?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primarycolor,
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "Enter your email address to reset your password. We'll send you a link to get back into your account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  label: "Email Address",
                  hinttext: "name@vitala.com",
                  controller: vm.emailController,
                  validator: vm.validateEmail,
                  labelColor: AppColors.primarycolor,
                  fillColor: const Color(0xffE4E8F2),
                  borderColor: AppColors.primarycolor,
                  prefixIcon: const Icon(
                    Icons.mail_outlined,
                    color: AppColors.primarycolor,
                  ),
                ),

                const SizedBox(height: 100),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: PrimaryButtonWidget(
                    fontsize: 16,
                    buttontext: "Reset Password",
                    buttonColor: AppColors.primarycolor,
                    textcolor: Colors.white,
                    onpress: () async {
                      if (!vm.formKey.currentState!.validate()) {
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("OTP sent successfully"),
                        ),
                      );

                      GoRouter.of(context).pushNamed(
                        AppRoutes.verify,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}