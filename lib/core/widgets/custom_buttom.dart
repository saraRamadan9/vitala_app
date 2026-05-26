
import 'package:flutter/material.dart';

class PrimaryButtonWidget extends StatelessWidget {
  final String? buttontext;
  final Color? buttonColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? textcolor;
  final double? fontsize; 
  final void Function()? onpress;

  const PrimaryButtonWidget({
    super.key,
    this.borderRadius,
    this.buttonColor,
    this.height,
    this.buttontext,
    this.width,
    this.textcolor,
    this.onpress,
    this.fontsize , 
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpress,
      style: ElevatedButton.styleFrom(
       backgroundColor: buttonColor ?? const Color.fromARGB(255, 243, 243, 243),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
        ),

        fixedSize: Size(width ?? 331 ,height ?? 56),
      ),
      child: Text(
        buttontext ?? "",
        style: TextStyle(color: textcolor ?? Color(0xff1D2190), fontSize: fontsize ?? 24),
      ),
    );
  }
}