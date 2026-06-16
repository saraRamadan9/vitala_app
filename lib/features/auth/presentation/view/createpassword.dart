import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/presentation/controller/resetpassword.dart';

class Createpassword extends StatefulWidget {
  const Createpassword({super.key});

  @override
  State<Createpassword> createState() => _CreatepasswordState();
}

class _CreatepasswordState extends State<Createpassword> {
  final vm = ResetPasswordViewModel();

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
        leading: const CustomBackButton(color: AppColors.primarycolor),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [

              const SizedBox(height: 10),

              // IMAGE
              Center(
                child: SizedBox(
                  height: 140,
                  child: Image.asset(
                    "assets/phone.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'Create New Password',
                textAlign: TextAlign.center,
                style: AppStyle.bluecolor.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              // PASSWORD FIELDS (Styled)
              Form(
                key: vm.formKey,
                child: Column(
                  children: [

                    CustomTextField(
                      label: 'New Password',
                      hinttext: "Enter new Password",
                      controller: vm.passwordController,
                      validator: vm.validatePassword,
                      ispassword: vm.isPasswordHidden,
                      fillColor: Colors.white,
                      borderColor: Colors.grey.shade300,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            vm.togglePasswordVisibility();
                          });
                        },
                        icon: Icon(
                          vm.isPasswordHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: AppColors.primarycolor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    CustomTextField(
                      label: 'Confirm Password',
                      hinttext: "Re-enter new password",
                      controller: vm.confirmPasswordController,
                      validator: vm.validateConfirmPassword,
                      ispassword: vm.isConfirmPasswordHidden,
                      fillColor: Colors.white,
                      borderColor: Colors.grey.shade300,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            vm.toggleConfirmPasswordVisibility();
                          });
                        },
                        icon: Icon(
                          vm.isConfirmPasswordHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: AppColors.primarycolor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // CONFIRM BUTTON (PRIMARY)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primarycolor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          bool success = await vm.resetPassword();

                          if (success && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Password updated successfully"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Confirm Password",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // LOGOUT TEXT BUTTON
                    TextButton(
                      onPressed: () {
                        GoRouter.of(context)
                            .pushNamed(AppRoutes.login);
                      },
                      child: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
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