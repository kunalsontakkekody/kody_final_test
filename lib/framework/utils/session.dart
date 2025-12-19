import 'dart:convert';
import 'dart:io';
import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../ui/utils/const/app_enums.dart' show SnackInfoEnum;
import '../../ui/utils/widgets/app_snack_bar.dart';

abstract class Session {
  static const String _authKey = "auth_key";

  static const String sessionBoxName = "session_box";

  static Box sessionBox = Hive.box(sessionBoxName);

  static UserModel? get userDetails {
    String? details = sessionBox.get(_authKey);
    if (details != null) {
      try {
        Map<String, dynamic> map = jsonDecode(details);
        return UserModel.fromJson(map);
      } catch (e) {}
    }
    return null;
  }

  static String? get accessToken {
    return userDetails?.accessToken;
  }

  static Future<bool> setUserDetails(UserModel? userDetails) async {
    try {
      if (userDetails == null) {
        await sessionBox.put(_authKey, null);
      } else {
        await sessionBox.put(_authKey, jsonEncode(userDetails.toJson()));
      }
      return true;
    } catch (e) {
      String msg;
      if (e is HiveError) {
        msg = e.message;
      } else if (e is MissingPluginException) {
        msg = e.message ?? "Missing Plugin of Hive";
      } else if (e is OSError) {
        msg = e.message;
      } else {
        msg = e.toString();
      }
      AppSnackBar.showMyCustomSnackBar(
        txt: msg,
        snackInfo: SnackInfoEnum.failure,
      );
    }
    return false;
  }
}
