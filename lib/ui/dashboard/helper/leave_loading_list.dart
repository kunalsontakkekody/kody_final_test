import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/theme/app_colors.dart';

class LeaveLoadingList extends StatelessWidget {
  const LeaveLoadingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemCount: 5,
        itemBuilder: (BuildContext context, int index) {
          return Shimmer.fromColors(
            baseColor: AppColors.dividerColor1,
            highlightColor: Colors.grey.shade50,
            direction: index % 2 == 0
                ? ShimmerDirection.ltr
                : ShimmerDirection.rtl,
            child: Container(
              height: 130.h,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: AppColors.clrF8F8F8,
                border: Border.all(color: AppColors.clrEDEDED, width: 1.h),
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) => 10.verticalSpace,
      ),
    );
  }
}
