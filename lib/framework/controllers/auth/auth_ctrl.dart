import 'package:email_validator/email_validator.dart';
import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/repository/auth/contracts/auth_repo.dart';
import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';
import 'package:final_kody_test/framework/utils/session.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/const/app_constant.dart';
import 'package:final_kody_test/ui/utils/const/app_enums.dart';
import 'package:final_kody_test/ui/utils/widgets/app_snack_bar.dart';
import 'package:final_kody_test/ui/utils/widgets/logout_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:injectable/injectable.dart';

import '../../dependency_injection/inject.dart';
import '../../provider/network/network_exceptions.dart'
    show showSnackBarByNetworkException;

final ChangeNotifierProvider<AuthCtrl> authCtrl =
    ChangeNotifierProvider<AuthCtrl>((_) => getIt<AuthCtrl>());

@injectable
class AuthCtrl extends ChangeNotifier {
  final AuthRepo _authRepo;

  AuthCtrl(this._authRepo);

  ///login email
  final TextEditingController emailCtrl = TextEditingController();

  String? emailValidator(String? data) {
    String? email = data?.trim();
    if (email == null || email.isEmpty) {
      return "Please enter email";
    } else if (!EmailValidator.validate(email)) {
      return "Please enter valid email";
    }
    return null;
  }

  ///login password
  final TextEditingController passCtrl = TextEditingController();

  String? passValidator(String? data) {
    String? pass = data?.trim();
    if (pass == null || pass.isEmpty) {
      return "Please enter password";
    }
    return null;
  }

  bool isPassVisible = true;

  void passVisibleToggle() {
    isPassVisible = !isPassVisible;
    notifyListeners();
  }

  final GlobalKey<FormState> loginKey = GlobalKey<FormState>();

  bool isLoginLoading = false;

  void login() async {
    if (!(loginKey.currentState?.validate() ?? false)) {
      return;
    }
    AppConstant.removeFocus;
    String email = emailCtrl.text.trim();
    String pass = passCtrl.text.trim();
    isLoginLoading = true;
    notifyListeners();
    ApiResponse<SuccessLoginModel> response = await _authRepo.login(
      email: email,
      pass: pass,
    );
    response.when(
      success: (data) async {
        if (data.data != null) {
          await Session.setUserDetails(data.data);
          AppSnackBar.showMyCustomSnackBar(
            txt: "Login Successfully",
            snackInfo: SnackInfoEnum.success,
          );
          ScreenRoutes.navKey.currentState?.pushNamedAndRemoveUntil(
            ScreenRoutes.profileRoute,
            (route) => false,
          );
          _clearLoginField();
        }
      },
      failure: showSnackBarByNetworkException,
    );
    isLoginLoading = false;
    notifyListeners();
  }

  void _clearLoginField() {
    emailCtrl.clear();
    passCtrl.clear();
    isLoginLoading = false;
  }

  Future<void> logout() async {
    bool permission = await showLogoutDialogAndReturnPersmission();
    if (!permission) return;
    await Session.setUserDetails(null);
    AppSnackBar.showMyCustomSnackBar(
      txt: "Logout successfully",
      snackInfo: SnackInfoEnum.success,
    );
    ScreenRoutes.navKey.currentState?.pushNamedAndRemoveUntil(
      ScreenRoutes.loginRoute,
      (route) => false,
    );
  }
}
