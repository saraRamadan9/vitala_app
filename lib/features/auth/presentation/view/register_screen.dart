import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/constants/style.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/viewmodel/viewmodel_auth.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final vm = AuthViewModel();

  bool isTermsAccepted = false;
  String? role;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // استلام الـ role من الـ extra
    role = GoRouterState.of(context).extra as String?;
  }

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
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        leading: const CustomBackButton(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: vm.formKey,
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// TITLE
                Text(
                  "Sign Up as ${role ?? ""}",
                  style: AppStyle.bluecolor,
                ),

                const SizedBox(height: 40),

                /// EMAIL
                CustomTextField(
                  label: "Email",
                  hinttext: "Enter Your Email Address",
                  controller: vm.emailController,
                  validator: vm.validateEmail,
                ),

                const SizedBox(height: 20),

                /// PASSWORD
                CustomTextField(
                  label: "Password",
                  hinttext: "Enter Your Password",
                  ispassword: vm.isPasswordHidden,
                  controller: vm.passwordController,
                  validator: vm.validatePassword,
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
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// CONFIRM PASSWORD
                CustomTextField(
                  label: "Confirm Password",
                  hinttext: "Confirm Your Password",
                  ispassword: vm.isConfirmPasswordHidden,
                  controller: vm.confirmPasswordController,
                  validator: vm.validateConfirmPassword,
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
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// TERMS
                Row(
                  children: [
                    Checkbox(
                      value: isTermsAccepted,
                      onChanged: (value) {
                        setState(() {
                          isTermsAccepted = value ?? false;
                        });
                      },
                      activeColor: Colors.green,
                      checkColor: Colors.white,
                    ),
                    const Expanded(
                      child: Text(
                        "I agree to Privacy Policy & Terms",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// BUTTON
                PrimaryButtonWidget(
                  buttontext: "Sign up",
                  onpress: () async {
                    if (!isTermsAccepted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("You must accept terms first"),
                        ),
                      );
                      return;
                    }

                    bool success = await vm.register();

                    if (success && context.mounted) {
                      // حفظ الـ role في ViewModel
                      vm.setRole(role ?? "");
                      
                      // الانتقال إلى Login مع تمرير الـ role
                      context.pushReplacementNamed(
                        AppRoutes.login,
                        extra: role,
                      );
                    }
                  },
                ),

                const SizedBox(height: 15),

                /// LOGIN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(AppRoutes.login);
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// DIVIDER
                const Row(
                  children: [
                    Expanded(child: Divider(color: Colors.white)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "OR sign up with",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.white)),
                  ],
                ),

                const SizedBox(height: 20),

                /// GOOGLE
                InkWell(
                  onTap: () {},
                  child: Image.asset("assets/google.png", width: 50),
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