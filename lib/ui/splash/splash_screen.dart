import 'package:final_kody_test/framework/utils/session.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/theme/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 1000), () {
      if (Session.userDetails == null) {
        ScreenRoutes.navKey.currentState?.pushReplacementNamed(
          ScreenRoutes.loginRoute,
        );
      } else {
        ScreenRoutes.navKey.currentState?.pushReplacementNamed(
          ScreenRoutes.profileRoute,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.clr283FCE,
      body: Padding(
        padding: EdgeInsets.only(top: 326.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Assets.svg.logo.svg(height: 74, width: 116.5.w, fit: BoxFit.fill),

            Container(
              height: 222.h,
              width: double.maxFinite,
              decoration: BoxDecoration(
                image: DecorationImage(
                  opacity: 1,
                  image: AssetImage(Assets.img.bottomBanner.path),
                  colorFilter: ColorFilter.mode(
                    AppColors.clr283FCE,
                    BlendMode.lighten,
                  ),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.bottomCenter,
              padding: EdgeInsets.only(bottom: 27.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "—— Crafted with ",
                    style: AppTextStyles.headerSmall.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  Icon(Icons.favorite, color: Colors.red, size: 17.sp),
                  Text(
                    " KodyTechnolab ——",
                    style: AppTextStyles.headerSmall.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
