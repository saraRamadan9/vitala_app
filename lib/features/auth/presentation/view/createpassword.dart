import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/viewmodel/resetpassword.dart';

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
      backgroundColor: AppColors.primarycolor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: vm.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                
                SizedBox(
                  height: 120,
                  child: Image.asset("assets/phone.png", fit: BoxFit.contain),
                ),

                const SizedBox(height: 20),

                Text(
                  'Create New Password',
                  style: AppStyle.bluecolor.copyWith(fontSize: 32),
                ),

                const SizedBox(height: 30),

                CustomTextField(
                  label: 'New Password',
                  hinttext: "Enter new Password",
                  controller: vm.passwordController,
                  validator: vm.validatePassword,
                  ispassword: vm.isPasswordHidden,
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
                      color: Colors.grey,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                CustomTextField(
                  label: 'Confirm Password',
                  hinttext: "Re-enter new password",
                  controller: vm.confirmPasswordController,
                  validator: vm.validateConfirmPassword,
                  ispassword: vm.isConfirmPasswordHidden,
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
                      color: Colors.grey,
                    ),
                  ),
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: PrimaryButtonWidget(
                    buttontext: "Confirm Password",
                    onpress: () async {
                      bool success = await vm.resetPassword();

                      if (success && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Password updated successfully"),
                          ),
                        );
                      }
                    },
                  ),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                  GoRouter.of(context).pushNamed(AppRoutes.login);

                  },
                  child: const Text(
                    "← Back to Login",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
