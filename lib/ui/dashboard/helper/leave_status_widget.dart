import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/ui/utils/theme/app_text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaveStatusWidget extends StatelessWidget {
  final LeaveRequestModel leaveRequestModel;

  Color get statusColor {
    if (leaveRequestModel.status == "PENDING") {
      return Colors.yellow;
    } else if (leaveRequestModel.status == "LEAVE_CANCELLED") {
      return Colors.red;
    }
    return Colors.black;
  }

  Color get statusColorShade {
    if (leaveRequestModel.status == "PENDING") {
      return Colors.yellow.shade50;
    } else if (leaveRequestModel.status == "LEAVE_CANCELLED") {
      return Colors.red.shade50;
    }
    return Colors.black;
  }

  double get statusTileWidth {
    if (leaveRequestModel.status == "PENDING") {
      return 80.w;
    } else if (leaveRequestModel.status == "LEAVE_CANCELLED") {
      return 120.w;
    }
    return 80.w;
  }

  const LeaveStatusWidget({super.key, required this.leaveRequestModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.h,
      width: statusTileWidth,
      decoration: BoxDecoration(
        color: statusColorShade,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: statusColor, width: 1.h),
      ),
      alignment: Alignment.center,
      child: Text(
        "${leaveRequestModel.status}",
        style: AppTextStyles.headerSmall.copyWith(
          color: statusColor,
          fontSize: 11.sp,
        ),
      ),
    );
  }
}
