import 'package:final_kody_test/framework/controllers/auth/auth_ctrl.dart';
import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';
import 'package:final_kody_test/framework/utils/session.dart';
import 'package:final_kody_test/ui/profile/helper/info_tile.dart';
import 'package:final_kody_test/ui/profile/helper/profile_tile.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../utils/theme/assets.gen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final AuthCtrl authCtrlWatch = ref.watch(authCtrl);
    UserModel? user = Session.userDetails;

    return Scaffold(
      body: user == null
          ? Center(child: Text("No data"))
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 48.h,
                          width: 48.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.clr1F1E1F,
                          ),
                          child: Assets.img.kodyLogo2.image(),
                        ),
                        Text(
                          "HRMS",
                          style: AppTextStyles.headerLarge.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 26.sp,
                          ),
                        ),
                        Icon(Icons.close),
                        InkWell(
                          onTap: authCtrlWatch.logout,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 5.w,
                            children: [
                              Text(
                                "Logout",
                                style: AppTextStyles.headerSmall.copyWith(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                ),
                              ),
                              Icon(Icons.logout_outlined, color: Colors.red),
                            ],
                          ),
                        ),
                      ],
                    ),
                    28.verticalSpace,
                    ProfileTile(userModel: user),
                    10.verticalSpace,
                    InkWell(
                      onTap: () {
                        ScreenRoutes.navKey.currentState?.pushNamed(
                          ScreenRoutes.dashRoute,
                        );
                      },
                      child: InfoTile(tile: "My Request"),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
