import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../routing/screen_routes.dart';
import '../theme/assets.gen.dart';

// Future<void> showCommonDialog({GlobalKey? key, required Widget child}) async {
//   final BuildContext? context = ScreenRoutes.navKey.currentContext;
//   if (context == null) return;
//
//   await showDialog(
//     context: context,
//     builder: (context) {
//       return Dialog(key: key, child: child);
//     },
//   );
// }

class CommonLoadingDialog {
  static final GlobalKey _key = GlobalKey();

  static bool get isLoadingOpen {
    return _key.currentContext != null;
  }

  static void closeLoaderIfOpen() {
    if (isLoadingOpen) {
      ScreenRoutes.navKey.currentState?.pop();
    }
  }

  static Future<void> showLoadingDialog() async {
    final BuildContext? context = ScreenRoutes.navKey.currentContext;
    if (context == null) return;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Center(
          key: _key,
          child: Assets.img.loading.image(height: 55.w, width: 55.w),
        );
      },
    );
  }
}
