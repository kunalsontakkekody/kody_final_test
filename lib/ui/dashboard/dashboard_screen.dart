import 'package:final_kody_test/framework/controllers/dash/dash_ctrl.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/ui/dashboard/add_edit_leave_request_dialog.dart';
import 'package:final_kody_test/ui/dashboard/helper/leave_loading_list.dart';
import 'package:final_kody_test/ui/dashboard/helper/leave_request_tile.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:final_kody_test/ui/utils/widgets/common_button.dart';
import 'package:final_kody_test/ui/utils/widgets/common_loading_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/const/app_enums.dart' show SliderStatus;
import '../utils/theme/assets.gen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashCtrl)
        ..fetchLeaveRequest()
        ..addSliderListener();
    });
  }

  @override
  Widget build(BuildContext context) {
    final DashCtrl dashCtrlWatch = ref.watch(dashCtrl);
    return PopScope(
      onPopInvokedWithResult: (_, _) => dashCtrlWatch.removeSliderListener(),
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 34.w,
          backgroundColor: Colors.transparent,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leading: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Assets.svg.sort.svg(height: 24.h, width: 24.w),
          ),
          title: Text(
            "Leaves",
            style: AppTextStyles.headerMedium.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          actions: [
            InkWell(
              onTap: dashCtrlWatch.scroll,
              child: Container(
                height: 32.h,
                width: 34.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3.r),
                  border: Border.all(color: AppColors.clrEDEDED, width: 1.w),
                ),
                child: Icon(
                  dashCtrlWatch.sliderStatus == SliderStatus.up
                      ? Icons.arrow_downward_rounded
                      : Icons.arrow_upward_rounded,
                ),
              ),
            ),
            10.horizontalSpace,
            CommonButton(
              width: 68.w,
              txt: "+ Add",
              height: 32.h,
              onTap: () => dashCtrlWatch.addEditLeaveRequest(),
            ),
            10.horizontalSpace,
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
          child: Column(
            spacing: 10.h,

            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("My Request List", style: AppTextStyles.headerMedium),
                  Assets.svg.funnel.svg(),
                ],
              ),
              if (dashCtrlWatch.leaveRequestUIState.isLoading)
                const LeaveLoadingList()
              else if (dashCtrlWatch
                      .leaveRequestUIState
                      .success
                      ?.data
                      ?.isEmpty ??
                  true)
                Expanded(child: Center(child: Text("No data")))
              else if (dashCtrlWatch
                      .leaveRequestUIState
                      .success
                      ?.data
                      ?.isNotEmpty ??
                  false)
                Expanded(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    controller: dashCtrlWatch.scrollController,
                    itemCount:
                        dashCtrlWatch
                            .leaveRequestUIState
                            .success
                            ?.data
                            ?.length ??
                        0,
                    itemBuilder: (BuildContext context, int index) {
                      final LeaveRequestModel model =
                          dashCtrlWatch
                              .leaveRequestUIState
                              .success
                              ?.data?[index] ??
                          LeaveRequestModel();
                      return LeaveRequestTile(leaveRequestModel: model);
                    },
                    separatorBuilder: (BuildContext context, int index) =>
                        10.verticalSpace,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
