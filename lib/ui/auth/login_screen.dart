import 'package:final_kody_test/ui/utils/const/app_constant.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/widgets/common_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../framework/controllers/auth/auth_ctrl.dart';
import '../utils/theme/assets.gen.dart';
import '../utils/widgets/common_text_form_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final AuthCtrl authCtrlWatch = ref.watch(authCtrl);
    return GestureDetector(
      onTap: () => AppConstant.removeFocus,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.only(
            top: 98.h,
            bottom: 25.h,
            left: 15.w,
            right: 15.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome Back!",
                style: AppTextStyles.headerLarge.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 20.sp,
                ),
              ),
              10.verticalSpace,
              Text(
                "Sign in to continue to HRMS",
                style: AppTextStyles.headerSmall.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.clr1F1E1F99,
                ),
              ),
              20.verticalSpace,
              Form(
                key: authCtrlWatch.loginKey,
                child: Column(
                  spacing: 20.h,
                  children: [
                    CommonTextFormField(
                      hintText: "Email",
                      labelText: "Enter email",
                      validator: authCtrlWatch.emailValidator,
                      textEditingController: authCtrlWatch.emailCtrl,
                      textInputType: TextInputType.emailAddress,
                    ),

                    CommonTextFormField(
                      hintText: "Password",
                      labelText: "Enter password",
                      validator: authCtrlWatch.passValidator,
                      textEditingController: authCtrlWatch.passCtrl,
                      maxLine: 1,
                      minLine: 1,
                      textInputType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      obscureText: authCtrlWatch.isPassVisible,
                      suffix: IconButton(
                        onPressed: authCtrlWatch.passVisibleToggle,
                        icon: authCtrlWatch.isPassVisible
                            ? Icon(Icons.visibility, size: 24.r)
                            : Assets.img.eyeClose.image(
                                height: 24.w,
                                width: 24.w,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              10.verticalSpace,
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forget Passsword?",
                    style: AppTextStyles.headerMedium.copyWith(
                      color: AppColors.clr283FCE,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              CommonButton(
                txt: authCtrlWatch.isLoginLoading ? null : "Login",
                centreWidget: authCtrlWatch.isLoginLoading
                    ? Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : null,
                onTap: authCtrlWatch.isLoginLoading
                    ? null
                    : authCtrlWatch.login,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
