import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../../utils/theme/assets.gen.dart';

class InfoTile extends StatelessWidget {
  final String tile;

  const InfoTile({super.key, required this.tile});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66.h,
      width: double.maxFinite,
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: AppColors.clrEDEDED, width: 1.h),
        ),
      ),
      alignment: Alignment.center,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
        leading: Assets.svg.home.svg(),
        title: Text(tile, style: AppTextStyles.bodyMedium),
        trailing: Icon(Icons.keyboard_arrow_right_rounded),
      ),
    );
  }
}
