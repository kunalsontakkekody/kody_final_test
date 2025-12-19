import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/repository/dash/model/add_leave_model.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';

import '../model/edit_leave_model.dart';
import '../model/success_leave_model.dart';

abstract class DashRepo {
  Future<ApiResponse<SuccessLeaveRequest>> fetchLeaveRequest();

  Future<ApiResponse> cancelLeave({required String leaveId});

  Future<ApiResponse<SuccessLeaveAddModel>> addLeave({
    required AddLeaveModel leave,
  });

  Future<ApiResponse<SuccessLeaveAddModel>> editLeave({
    required EditLeaveModel leave,
  });
}
