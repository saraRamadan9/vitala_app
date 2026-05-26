import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hinttext;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool? ispassword;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? fontSize;
  final Color? fillColor;
  final Color? hintColor;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hinttext,
    required this.controller,
    this.validator,
    this.ispassword,
    this.suffixIcon,
    this.fillColor,
    this.prefixIcon,
    this.fontSize,
    this.hintColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 4),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),

        Center(
          child: SizedBox(
            width: 370,
            height: 52,
            child: TextFormField(
              controller: controller,
              obscureText: ispassword ?? false,
              validator: validator,
              style: const TextStyle(fontSize: 14, color: Colors.black),

              decoration: InputDecoration(
                filled: true,
                fillColor: fillColor ?? Colors.white,

                hintText: hinttext,
                hintStyle: TextStyle(
                  fontSize: fontSize ?? 12,
                  fontWeight: FontWeight.w300,
                  color: hintColor ?? AppColors.primarycolor,
                ),

                suffixIcon: suffixIcon,
                prefixIcon: prefixIcon,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}