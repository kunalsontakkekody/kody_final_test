import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

abstract class AppTextStyles {
  static const String fontFamily = "Popping";

  //static const Color _color1 = Color(0xFF1A2D31);

  static TextStyle get headerLarge => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
  );

  static TextStyle get headerMedium => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w600,
    fontSize: 16.sp,
  );

  static TextStyle get headerSmall => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w600,
    fontSize: 14.sp,
  );

  static TextStyle get bodyLarge => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
  );

  static TextStyle get bodyMedium => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
  );

  static TextStyle get bodySmall => TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primaryDarkColor,
    fontWeight: FontWeight.w400,
    fontSize: 12.sp,
  );
}
