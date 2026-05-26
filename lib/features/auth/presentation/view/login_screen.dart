import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/viewmodel/viewmodel_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final vm = AuthViewModel();
  String? receivedRole;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // استلام الـ role من الـ extra
    receivedRole = GoRouterState.of(context).extra as String?;
    if (receivedRole != null) {
      vm.setRole(receivedRole!);
    }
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
        backgroundColor: Colors.transparent,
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
                const SizedBox(height: 20),

                const Text(
                  "Log in",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 50),

                /// EMAIL
                CustomTextField(
                  label: "Email Address",
                  hinttext: "Enter Your Email Address",
                  controller: vm.emailController,
                  validator: vm.validateEmail,
                ),

                const SizedBox(height: 24),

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
                      color: Colors.grey[700],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                /// FORGOT PASSWORD
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      GoRouter.of(context).pushNamed(AppRoutes.forgetpassword);
                    },
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                PrimaryButtonWidget(
                  buttontext: "Log in",
                  onpress: () async {
                    bool success = await vm.login();

                    if (success && context.mounted) {
                      String role = vm.userRole ?? receivedRole ?? "Patient";

                      switch (role) {
                        case "Patient":
                          GoRouter.of(context).pushReplacementNamed(AppRoutes.home);
                          break;

                        case "Doctor":
                          GoRouter.of(context).pushReplacementNamed(AppRoutes.home);
                          // .pushNamed(AppRoutes.doctor);
                          break;

                        case "Pharmacist":
                          GoRouter.of(context).pushReplacementNamed(AppRoutes.pharmacy);
                          break;

                        case "Admin":
                          GoRouter.of(context).pushReplacementNamed(AppRoutes.home);
                          // .pushNamed(AppRoutes.admin);
                          break;

                        default:
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Unknown user role")),
                          );
                      }
                    }
                  },
                ),

                const SizedBox(height: 32),

                const Row(
                  children: [
                    Expanded(
                      child: Divider(color: Colors.white70, thickness: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "or sign up with",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Colors.white70, thickness: 1),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                TextButton(
                  onPressed: () {},
                  child: Image.asset('assets/google.png', width: 50),
                ),

                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an Account? ",
                      style: TextStyle(color: Colors.white70),
                    ),
                    TextButton(
                      onPressed: () {
                        GoRouter.of(context).pushNamed(AppRoutes.register);
                      },
                      child: const Text(
                        "sign up",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}