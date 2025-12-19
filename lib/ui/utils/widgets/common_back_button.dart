import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../routing/screen_routes.dart';

class CommonBackButton extends StatelessWidget {
  final Color? color;
  final void Function()? onTap;

  const CommonBackButton({super.key, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? ScreenRoutes.navKey.currentState?.pop,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(5.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: color ?? Colors.white),
        ),
        child: Icon(
          Icons.arrow_back_ios_outlined,
          color: color ?? Colors.white,
          size: 20.r,
        ),
      ),
    );
  }
}
