import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CommonButton extends StatelessWidget {
  final double? height;
  final double? width;
  final Color? color;
  final Color? txtColor;
  final String? txt;
  final Widget? centreWidget;
  final void Function()? onTap;

  const CommonButton({
    super.key,
    this.width,
    this.height,
    this.color,
    this.txt,
    this.centreWidget,
    this.txtColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height ?? 56.h,
        width: width ?? double.maxFinite,
        decoration: BoxDecoration(
          color: color ?? AppColors.clr283FCE,
          borderRadius: BorderRadius.circular(6.r),
        ),
        alignment: Alignment.center,
        child:
            centreWidget ??
            Text(
              txt ?? "No txt",
              style: AppTextStyles.headerMedium.copyWith(
                fontSize: 16.sp,
                color: txtColor ?? Colors.white,
              ),
            ),
      ),
    );
  }
}
