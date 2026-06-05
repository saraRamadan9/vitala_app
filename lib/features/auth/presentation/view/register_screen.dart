import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/presentation/view_model/viewmodel_auth.dart';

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
      backgroundColor: AppColors.secandarycolor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(color: Color(0xff1D2190)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: vm.formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// TITLE (كما هو)
                Text(
                  "Sign Up as ${role ?? ""}",
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primarycolor,
                  ),
                ),

                const SizedBox(height: 40),

                /// EMAIL (كما هو)
                CustomTextField(
                  label: "Email Address",
                  hinttext: "Enter Your Email Address",
                  controller: vm.emailController,
                  validator: vm.validateEmail,
                  labelColor: const Color(0xff1D2190),
                  fillColor: const Color(0xffE4E8F2),
                  borderColor: AppColors.primarycolor,
                ),

                const SizedBox(height: 20),

                /// PASSWORD
                CustomTextField(
                  label: "Password",
                  hinttext: "Enter Your Password",
                  ispassword: vm.isPasswordHidden,
                  controller: vm.passwordController,
                  validator: vm.validatePassword,
                  labelColor: const Color(0xff1D2190),
                  fillColor: const Color(0xffE4E8F2),
                  borderColor: AppColors.primarycolor,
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
                  labelColor: const Color(0xff1D2190),
                  fillColor: const Color(0xffE4E8F2),
                  borderColor: AppColors.primarycolor,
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

                /// TERMS (زي ما هو)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: isTermsAccepted,
                      onChanged: (value) {
                        setState(() {
                          isTermsAccepted = value ?? false;
                        });
                      },
                      activeColor: const Color(0xff1D2190),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(AppRoutes.privacyPolicy);
                        },
                        child: const Text(
                          "I agree to Privacy Policy & Terms",
                          style: TextStyle(
                            color: Color(0xff1D2190),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// 🔥 SIGN UP (FIXED NAVIGATION ONLY)
                PrimaryButtonWidget(
                  buttontext: "Sign up",
                  buttonColor: const Color(0xff1D2190),
                  textcolor: Colors.white,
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
                      vm.setRole(role ?? "");

                      /// ✅ FIX ONLY: go to OTP instead of login
                      context.pushNamed(
                        AppRoutes.verify,
                        extra: role,
                      );
                    }
                  },
                ),

                const SizedBox(height: 15),

                /// LOGIN (زي ما هو)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(color: AppColors.primarycolor),
                    ),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(AppRoutes.login);
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: AppColors.primarycolor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// DIVIDER (زي ما هو)
                const Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.primarycolor)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "OR sign up with",
                        style: TextStyle(color: AppColors.primarycolor),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.primarycolor)),
                  ],
                ),

                const SizedBox(height: 20),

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