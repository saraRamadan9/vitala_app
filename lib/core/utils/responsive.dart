import 'package:sizer/sizer.dart';

class AppSize {
  // ================= TEXT =================

  static double get headline1 => 24.sp;
  static double get headline2 => 20.sp;
  static double get title => 18.sp;
  static double get body => 16.sp;
  static double get bodySmall => 14.sp;
  static double get caption => 12.sp;

  // ================= SPACING =================

  static double get p4 => 4;
  static double get p8 => 8;
  static double get p10 => 10;
  static double get p12 => 12;
  static double get p16 => 16;
  static double get p20 => 20;
  static double get p24 => 24;
  static double get p32 => 32;
  static double get p40 => 40;

  // ================= ICONS =================

  static double get iconSmall => 4.w;
  static double get iconMedium => 5.w;
  static double get iconLarge => 6.w;

  // ================= BUTTONS =================

  static double get buttonHeight => 6.5.h;

  // ================= SCREEN =================

  static double get screenWidth => 100.w;
  static double get screenHeight => 100.h;

  // ================= HELPERS =================

  static double width(double value) => value.w;
  static double height(double value) => value.h;
}