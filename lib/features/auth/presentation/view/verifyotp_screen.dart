import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/core/widgets/custom_back_button.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/auth/presentation/view_model/verify_view_model.dart';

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
        content: Text("Code sent successfully"),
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
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.secandarycolor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(color: Color(0xff1D2190)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [

              const SizedBox(height: 20),

              
              const Text(
                "Verify Account",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primarycolor,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Enter the 4-digit code sent to your email",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.primarycolor,
                ),
              ),

              const SizedBox(height: 50),

              /// OTP FIELDS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: SizedBox(
                      width: size.width * 0.14,
                      height: 65,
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
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: const Color(0xffE4E8F2),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xff1D2190),
                              width: 1.5,
                            ),
                          ),
                        ),
                        onChanged: (value) =>
                            _logic.onDigitChanged(index, value, context),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 40),

              Text(
                _logic.timerText,
                style: const TextStyle(
                  color: AppColors.primarycolor,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

            

              const SizedBox(height: 130),

                TextButton(
                onPressed: _logic.canResend ? _resendCode : null,
                child: const Text(
                  "Resend Code",
                  style: TextStyle(
                    color: Color(0xff1D2190),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: PrimaryButtonWidget(
                  buttontext:
                      _logic.isLoading ? "Verifying..." : "Verify",
                  buttonColor: const Color(0xff1D2190),
                  textcolor: Colors.white,
                  onpress: _logic.isLoading ? null : _verify,
                ),
              ),

              const SizedBox(height: 20),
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