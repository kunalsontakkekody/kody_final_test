import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/widgets/common_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/assets.gen.dart';

bool? _permissionFlag;

Future<bool> showLogoutDialogAndReturnPersmission() async {
  final BuildContext? context = ScreenRoutes.navKey.currentContext;
  if (context == null) return false;
  _permissionFlag = null;
  await showDialog(
    context: context,
    builder: (context) {
      return _LogoutDialog();
    },
  );
  return _permissionFlag ?? false;
}

class _LogoutDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      icon: Assets.svg.warning.svg(),
      title: Text(
        "Logout",
        style: AppTextStyles.headerMedium.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: 16.sp,
        ),
      ),
      content: Container(
        width: 343.w,

        height: 50.h,
        alignment: Alignment.center,
        child: Text(
          "Are you sure you want to log out?",
          style: AppTextStyles.headerMedium.copyWith(
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
          ),
        ),
      ),

      contentPadding: EdgeInsets.zero,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      actions: [
        CommonButton(
          height: 44.h,
          width: 142.w,
          txt: "Yes,Logout",
          onTap: () {
            _permissionFlag = true;
            ScreenRoutes.navKey.currentState?.pop();
          },
        ),
        CommonButton(
          txt: "Cancel",
          height: 44.h,
          width: 142.w,
          color: AppColors.clrE2E2E2,
          txtColor: AppColors.clr1F1E1F,
          onTap: ScreenRoutes.navKey.currentState?.pop,
        ),
      ],
    );
  }
}
