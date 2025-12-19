import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/widgets/my_cache_img_loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

class ProfileTile extends StatelessWidget {
  final UserModel userModel;

  const ProfileTile({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 90.h,
      decoration: BoxDecoration(
        color: AppColors.clr283FCE,
        borderRadius: BorderRadius.circular(20.r),
      ),
      alignment: Alignment.center,
      child: ListTile(
        leading: MyCacheImgLoader(
          imgUrl: userModel.profileImage ?? "",
          borderRadius: 28.r,
          height: 56.w,
          width: 56.h,
        ),

        title: Text(
          userModel.name ?? "No data",
          style: AppTextStyles.headerSmall.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 14.sp,
          ),
        ),
        subtitle: Text(
          userModel.email ?? "No data",
          style: AppTextStyles.headerSmall.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 12.sp,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_sharp,
          size: 20.r,
          color: Colors.white,
        ),
      ),
    );
  }
}
