import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

final BorderRadius _borderRadius = BorderRadius.circular(10.r);

final OutlineInputBorder myErrorBorder = OutlineInputBorder(
  borderRadius: _borderRadius,
  borderSide: BorderSide(color: Colors.red, width: 0.5.w),
);

final OutlineInputBorder myNormalBorder = OutlineInputBorder(
  borderRadius: _borderRadius,
  borderSide: BorderSide(color: AppColors.clrC7C7C7, width: 0.5.w),
);
