import 'package:final_kody_test/framework/controllers/dash/dash_ctrl.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/framework/utils/extensions/date_time_extension.dart';
import 'package:final_kody_test/ui/dashboard/helper/leave_status_widget.dart';
import 'package:final_kody_test/ui/dashboard/leaves_details_page.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/widgets/common_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/theme/assets.gen.dart';

class LeaveRequestTile extends ConsumerWidget {
  final LeaveRequestModel leaveRequestModel;

  const LeaveRequestTile({super.key, required this.leaveRequestModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        ScreenRoutes.navKey.currentState?.push(
          MaterialPageRoute(
            builder: (context) =>
                LeavesDetailsPage(leaveRequestModel: leaveRequestModel),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.clrF8F8F8,
          border: Border.all(color: AppColors.clrEDEDED, width: 1.h),
          borderRadius: BorderRadius.circular(6.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        child: Column(
          spacing: 10.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Leave type",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.leaveType ?? "No data",
                  style: AppTextStyles.headerSmall.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Leave Date",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.createdAt?.format ?? "No data",
                  style: AppTextStyles.headerSmall.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),

            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 10.w,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LeaveStatusWidget(leaveRequestModel: leaveRequestModel),
                    if (leaveRequestModel.status == "PENDING")
                      InkWell(
                        onTap: () => ref
                            .read(dashCtrl)
                            .addEditLeaveRequest(leave: leaveRequestModel),
                        child: Row(
                          children: [
                            Text(
                              "Edit",
                              style: AppTextStyles.headerSmall.copyWith(
                                color: AppColors.clr283FCE,
                                fontSize: 12.sp,
                              ),
                            ),
                            Assets.svg.edit.svg(height: 20.h, width: 20.w),
                          ],
                        ),
                      ),
                  ],
                ),
                if (leaveRequestModel.status == "PENDING")
                  CommonButton(
                    width: 70.w,
                    height: 35.h,
                    txt: "Cancel",
                    onTap: () => ref
                        .read(dashCtrl)
                        .cancelLeave(leaveId: leaveRequestModel.uuid),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
