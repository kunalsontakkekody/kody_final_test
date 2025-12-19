import 'package:final_kody_test/framework/controllers/auth/auth_ctrl.dart';
import 'package:final_kody_test/framework/controllers/dash/dash_ctrl.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/widgets/common_button.dart';
import 'package:final_kody_test/ui/utils/widgets/common_drop_down_form_field_button.dart';
import 'package:final_kody_test/ui/utils/widgets/common_text_form_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final GlobalKey dialogKey = GlobalKey();

void showAddEditLeaveRequestDialog() {
  final BuildContext? context = ScreenRoutes.navKey.currentContext;
  if (context == null) {
    return;
  }
  showDialog(
    context: context,
    builder: (context) {
      return _AddEditLeaveRequestDialog();
    },
  );
}

class _AddEditLeaveRequestDialog extends ConsumerWidget {
  const _AddEditLeaveRequestDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DashCtrl dashCtrlWatch = ref.watch(dashCtrl);
    return AlertDialog(
      key: dialogKey,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      insetPadding: EdgeInsets.zero,
      title: Text(
        dashCtrlWatch.crtEditLeave != null
            ? "Edit Leave Request"
            : "Add leave Request",
      ),
      content: SizedBox(
        width: 300.w,
        child: SingleChildScrollView(
          child: Form(
            key: dashCtrlWatch.addEditKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 15.h,
              children: [
                CommonDropDownFormFieldButton(
                  labelText: "Leave Type",
                  hintText: "Leave",
                  itemList: dashCtrlWatch.leaveTypeList,
                  onChange: dashCtrlWatch.onChangeLeaveType,
                  validator: dashCtrlWatch.validateLeave,
                  selectedItem: dashCtrlWatch.selectedLeaveType,
                  enable: dashCtrlWatch.crtEditLeave == null,
                ),
                CommonTextFormField(
                  readOnly: true,
                  textEditingController: dashCtrlWatch.dateCtrl,
                  onTap: dashCtrlWatch.dateOnTap,
                  labelText: "From to End date",
                  hintText: "Date",
                  validator: dashCtrlWatch.validateDate,
                  suffix: Icon(Icons.date_range),
                ),
                CommonTextFormField(
                  minLine: 5,
                  maxLine: 6,
                  labelText: "Reason",
                  hintText: "Reason",
                  validator: dashCtrlWatch.validateReason,
                  textEditingController: dashCtrlWatch.reasonCtrl,
                  textInputAction: TextInputAction.done,
                ),
              ],
            ),
          ),
        ),
      ),
      actionsAlignment: MainAxisAlignment.start,
      actions: [
        CommonButton(
          width: 100.w,
          height: 40.h,
          txt: dashCtrlWatch.addEditLoader
              ? null
              : dashCtrlWatch.crtEditLeave == null
              ? "Add"
              : "Update",
          centreWidget: dashCtrlWatch.addEditLoader
              ? Center(child: CircularProgressIndicator(color: Colors.white))
              : null,
          onTap: dashCtrlWatch.addEditLoader ? null : dashCtrlWatch.submitLeave,
        ),
      ],
    );
  }
}
