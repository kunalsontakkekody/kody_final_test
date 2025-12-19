import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/border_styles.dart';

class CommonTextFormField extends StatelessWidget {
  final FocusNode? focusNode;
  final TextInputType? textInputType;
  final BorderRadius? borderRadius;
  final String? hintText;
  final TextStyle? hintTextStyle;
  final void Function(String? value)? onChanged;
  final String? Function(String?)? validator;
  final String? labelText;
  final TextStyle? labelTextStyle;
  final TextInputAction? textInputAction;
  final TextEditingController? textEditingController;
  final TextStyle? textFieldStyle;
  final String? obscuringCharacter;
  final List<TextInputFormatter>? textInputFormatter;
  final VoidCallback? onTap;
  final bool? readOnly;
  final Widget? leadingIcon;
  final Widget? suffix;
  final Color? fillColor;
  final bool? obscureText;
  final int minLine;
  final int maxLine;
  final EdgeInsets? contentPadding;
  final Widget? leadingWidget;
  final AutovalidateMode autoValidateMode;

  const CommonTextFormField({
    super.key,
    this.textEditingController,
    this.textFieldStyle,
    this.textInputType,
    this.textInputAction,
    this.hintText,
    this.labelText,
    this.labelTextStyle,
    this.validator,
    this.focusNode,
    this.borderRadius,
    this.textInputFormatter,
    this.obscuringCharacter,
    this.hintTextStyle,
    this.onChanged,
    this.onTap,
    this.readOnly,
    this.suffix,
    this.fillColor,
    this.leadingIcon,
    this.obscureText,
    this.minLine = 1,
    this.maxLine = 3,
    this.contentPadding,
    this.leadingWidget,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      focusNode: focusNode,
      controller: textEditingController,
      readOnly: readOnly ?? false,
      obscureText: obscureText ?? false,
      autovalidateMode: autoValidateMode,
      obscuringCharacter: obscuringCharacter ?? "*",
      inputFormatters: textInputFormatter,
      keyboardType: textInputType ?? TextInputType.text,
      textInputAction: textInputAction ?? TextInputAction.next,
      minLines: minLine,
      maxLines: maxLine,
      validator: validator,
      onChanged: onChanged,
      style:
          textFieldStyle ?? AppTextStyles.headerSmall.copyWith(fontSize: 14.sp),

      decoration: InputDecoration(
        contentPadding: contentPadding,
        isDense: true,
        prefixIcon: leadingIcon,
        prefix: leadingWidget,
        suffixIcon: suffix,
        labelText: labelText,
        hintText: hintText ?? "",

        hintStyle:
            hintTextStyle ??
            AppTextStyles.bodySmall.copyWith(color: AppColors.dividerColor2),
        fillColor: fillColor ?? Colors.transparent,
        filled: fillColor != null,
        focusedBorder: myNormalBorder,
        focusedErrorBorder: myErrorBorder,
        enabledBorder: myNormalBorder,
        //disabledBorder: myNormalBorder,
        errorBorder: myErrorBorder,
        border: myNormalBorder,
      ),
    );
  }
}
