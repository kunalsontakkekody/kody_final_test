import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

class CommonFavWidget extends StatelessWidget {
  final bool isFav;
  final double? iconSize;

  const CommonFavWidget({super.key, this.isFav = false, this.iconSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.r),
      margin: EdgeInsets.only(right: 10.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.dividerColor2,
            blurRadius: 6.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.favorite,
        color: isFav ? AppColors.orangeAccent : AppColors.dividerColor2,
        size: iconSize ?? 15.r,
      ),
    );
  }
}
