import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/auth/viewmodel/verify_view_model.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  late VerifyLogic _logic;

  @override
  void initState() {
    super.initState();

    _logic = VerifyLogic(
      onStateChanged: () {
        if (!mounted) return;
        setState(() {});
      },
    );

    _logic.startTimer();
  }

  void _resendCode() {
    _logic.startTimer();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Verification code sent to your email"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _verify() async {
    if (!_logic.isOtpComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter the 4-digit code"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _logic.isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _logic.isLoading = false);

    if (context.mounted) {
      GoRouter.of(context).pushNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primarycolor,
        elevation: 0,
        leading: const CustomBackButton(color: Colors.white),
      ),
      backgroundColor: AppColors.primarycolor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [

              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0xFF3B82F6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mark_email_read_rounded,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Verify Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "please enter the 4-digits code\nsent to your email",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 50),

              // OTP
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) {
                  return SizedBox(
                    width: 60,
                    height: 70,
                    child: TextField(
                      controller: _logic.controllers[index],
                      focusNode: _logic.focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      decoration: const InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) =>
                          _logic.onDigitChanged(index, value, context),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 16),

              Text(
                _logic.timerText,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 60),

              // RESEND
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Didn't receive code? ",
                    style: TextStyle(color: Colors.white70),
                  ),
                  TextButton(
                    onPressed: _logic.canResend ? _resendCode : null,
                    child: Text(
                      "Resend",
                      style: TextStyle(
                        color: _logic.canResend
                            ? Colors.white
                            : Colors.white54,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              PrimaryButtonWidget(
                buttontext:
                    _logic.isLoading ? "Verifying..." : "Verify",
                onpress: _logic.isLoading ? null : _verify,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _logic.dispose();
    super.dispose();
  }
}