import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/framework/utils/extensions/date_time_extension.dart';
import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/theme/app_colors.dart';
import '../utils/theme/app_text_styles.dart';
import '../utils/theme/assets.gen.dart';
import '../utils/widgets/common_button.dart';
import 'helper/leave_status_widget.dart';

class LeavesDetailsPage extends StatefulWidget {
  final LeaveRequestModel leaveRequestModel;

  const LeavesDetailsPage({super.key, required this.leaveRequestModel});

  @override
  State<LeavesDetailsPage> createState() => _LeavesDetailsPageState();
}

class _LeavesDetailsPageState extends State<LeavesDetailsPage> {
  late final LeaveRequestModel leaveRequestModel;

  @override
  void initState() {
    super.initState();
    this.leaveRequestModel = widget.leaveRequestModel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leadingWidth: 36.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: InkWell(
            onTap: () {
              ScreenRoutes.navKey.currentState?.pop();
            },
            child: Assets.svg.back.svg(height: 24.h, width: 24.w),
          ),
        ),
        title: Text("Leave Details", style: AppTextStyles.headerMedium),
      ),
      body: Container(
        height: 280.h,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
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
                  "${leaveRequestModel.startDate?.format ?? "No data"} ${leaveRequestModel.endDate?.format ?? "No data"}",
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
                  "Applied On",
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Reason",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.leaveReason ?? "No data",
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
                  "Reject Comment",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.rejectComment.toString(),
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
                  "Approval",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.approverName.toString(),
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
                  "HR",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  leaveRequestModel.hrApproverName.toString(),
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
                Text(
                  "Status",
                  style: AppTextStyles.headerSmall.copyWith(
                    color: AppColors.clr7E7E7E,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                LeaveStatusWidget(leaveRequestModel: leaveRequestModel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
