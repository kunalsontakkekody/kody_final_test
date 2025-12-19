import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_text_styles.dart';
import '../theme/border_styles.dart';

class CommonDropDownFormFieldButton extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final List<String> itemList;
  final void Function(String?)? onChange;
  final String? selectedItem;
  final String? Function(String?)? validator;
  final bool enable;

  const CommonDropDownFormFieldButton({
    super.key,
    this.hintText,
    this.labelText,
    required this.itemList,
    this.onChange,
    this.selectedItem,
    this.validator,
    this.enable = true,
  });

  DropdownButtonFormField<String> get _dropdownButtonFormField =>
      DropdownButtonFormField<String>(
        isExpanded: false,
        isDense: true,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        value: selectedItem,
        borderRadius: BorderRadius.circular(20.r),
        validator: validator,
        items: List.generate(itemList.length, (i) {
          return DropdownMenuItem(value: itemList[i], child: Text(itemList[i]));
        }),
        onChanged: onChange,
        style: AppTextStyles.headerSmall.copyWith(fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hintText,
          labelText: labelText,
          errorBorder: myErrorBorder,
          labelStyle: TextStyle(fontSize: 11.sp),
          hintStyle: TextStyle(fontSize: 12.sp),
          focusedErrorBorder: myErrorBorder,
          focusedBorder: myNormalBorder,
          enabledBorder: myNormalBorder,
          border: myNormalBorder,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return enable
        ? _dropdownButtonFormField
        : IgnorePointer(child: _dropdownButtonFormField);
  }
}
