import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/core/widgets/custom_text_field.dart';
import 'package:vitala_app/features/auth/presentation/controller/viewmodel_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthViewModel vm = AuthViewModel();
  String? receivedRole;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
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

  void _navigateBasedOnRole(String role) {
    switch (role) {
      case "Patient":
        context.pushReplacementNamed(AppRoutes.home);
        break;
      case "Doctor":
        context.pushReplacementNamed(AppRoutes.docotrhome);
        break;
      case "Pharmacist":
  context.pushReplacementNamed(AppRoutes.pharmacistHome);  
        break;
      case "Admin":
        context.pushReplacementNamed(AppRoutes.home);
        break;
      default:
        context.pushReplacementNamed(AppRoutes.home);
    }
  }

  Future<void> _handleGoogleSignIn() async {
    final role = await vm.signInWithGoogle();
    if (!mounted) return;

    if (role != null) {
      _navigateBasedOnRole(role);
    } else if (vm.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.errorMessage!)),
      );
    }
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
            child: AutofillGroup(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Log in",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primarycolor,
                    ),
                  ),
                  const SizedBox(height: 50),

                  CustomTextField(
                    labelColor: const Color(0xff1D2190),
                    borderColor: AppColors.primarycolor,
                    fillColor: const Color(0xffE4E8F2),
                    label: "Email Address",
                    hinttext: "Enter Your Email Address",
                    controller: vm.emailController,
                    validator: vm.validateEmail,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                  ),

                  const SizedBox(height: 24),

                  CustomTextField(
                    fillColor: const Color(0xffE4E8F2),
                    borderColor: AppColors.primarycolor,
                    label: "Password",
                    labelColor: const Color(0xff1D2190),
                    hinttext: "Enter Your Password",
                    ispassword: vm.isPasswordHidden,
                    controller: vm.passwordController,
                    validator: vm.validatePassword,
                    autofillHints: const [AutofillHints.password],
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          vm.togglePasswordVisibility();
                        });
                      },
                      icon: Icon(
                        vm.isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        GoRouter.of(context).pushNamed(AppRoutes.forgetpassword);
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: AppColors.primarycolor,
                          decoration: TextDecoration.underline,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  PrimaryButtonWidget(
                    buttontext: vm.isLoading ? "login..." : "Log in",
                    buttonColor: const Color(0xff1D2190),
                    textcolor: Colors.white,
                    onpress: vm.isLoading
                        ? null
                        : () async {
                            // Save credentials to autofill service before login
                            TextInput.finishAutofillContext();
                            final role = await vm.login();
                            if (!mounted) return;
                            if (role != null) {
                              _navigateBasedOnRole(role);
                            } else if (vm.errorMessage != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(vm.errorMessage!)),
                              );
                            }
                          },
                  ),

                  const SizedBox(height: 32),

                  const Row(
                    children: [
                      Expanded(child: Divider(color: AppColors.primarycolor, thickness: 1)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "or sign in with",
                          style: TextStyle(color: AppColors.primarycolor, fontSize: 14),
                        ),
                      ),
                      Expanded(child: Divider(color: AppColors.primarycolor, thickness: 1)),
                    ],
                  ),

                  const SizedBox(height: 28),

                  InkWell(
                    onTap: _handleGoogleSignIn,
                    child: Image.asset('assets/google.png', width: 50),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an Account?",
                        style: TextStyle(color: AppColors.primarycolor),
                      ),
                      TextButton(
                        onPressed: () {
                          GoRouter.of(context).pushNamed(AppRoutes.register);
                        },
                        child: const Text(
                          "sign up",
                          style: TextStyle(
                            color: AppColors.primarycolor,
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
      ),
    );
  }
}
