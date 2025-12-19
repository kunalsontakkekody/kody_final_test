import 'package:flutter/material.dart';

import '../const/app_enums.dart' show SnackInfoEnum;

abstract class AppSnackBar {
  // global key for showing snack,without need of context
  static final GlobalKey<ScaffoldMessengerState> snackBarKey =
      GlobalKey<ScaffoldMessengerState>();

  static Color _getSnackBarBgColor({required SnackInfoEnum snackInfo}) {
    if (snackInfo == SnackInfoEnum.failure) {
      return Colors.red;
    } else if (snackInfo == SnackInfoEnum.success) {
      return Colors.green;
    } else {
      return Colors.grey;
    }
  }

  // showing snack bar ,without need of context
  static void showMyCustomSnackBar({
    required String txt,
    required SnackInfoEnum snackInfo,
  }) {
    snackBarKey.currentState?.clearSnackBars();
    snackBarKey.currentState?.showSnackBar(
      SnackBar(
        showCloseIcon: true,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: _getSnackBarBgColor(snackInfo: snackInfo),
        content: Text(txt, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
