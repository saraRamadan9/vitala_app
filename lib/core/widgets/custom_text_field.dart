import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hinttext;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool ispassword;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? fontSize;
  final Color? fillColor;
  final Color? hintColor;

  final bool hasBorder;
  final Color borderColor;
  final double borderWidth;

  final Color? labelColor;

  // ✅ الإضافة الجديدة
  final List<String>? autofillHints;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hinttext,
    required this.controller,
    this.validator,
    this.ispassword = false,
    this.suffixIcon,
    this.prefixIcon,
    this.fontSize,
    this.fillColor,
    this.hintColor,

    this.hasBorder = true,
    this.borderColor = AppColors.primarycolor,
    this.borderWidth = 1,

    this.labelColor,

    // ✅ الإضافة الجديدة
    this.autofillHints,
    this.keyboardType,
  });

  OutlineInputBorder _border() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: borderColor,
        width: borderWidth,
      ),
    );
  }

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
              style: TextStyle(
                color: labelColor ?? Colors.white,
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
              obscureText: ispassword,
              validator: validator,
              style: const TextStyle(fontSize: 14, color: Colors.black),

              // ✅ الإضافة الجديدة
              autofillHints: autofillHints,
              keyboardType: keyboardType,

              decoration: InputDecoration(
                filled: true,
                fillColor: fillColor ?? Colors.white,

                hintText: hinttext,
                hintStyle: TextStyle(
                  fontSize: fontSize ?? 12,
                  fontWeight: FontWeight.w300,
                  color: hintColor ?? AppColors.primarycolor,
                ),

                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),

                border: hasBorder ? _border() : InputBorder.none,
                enabledBorder: hasBorder ? _border() : InputBorder.none,
                focusedBorder: hasBorder ? _border() : InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
