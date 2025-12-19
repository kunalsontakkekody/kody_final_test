import 'package:dio/dio.dart';
import 'package:final_kody_test/framework/provider/network/api_end_points.dart';
import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/provider/network/dio/dio_client.dart';
import 'package:final_kody_test/framework/repository/dash/contract/dash_repo.dart';
import 'package:final_kody_test/framework/repository/dash/model/add_leave_model.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:injectable/injectable.dart';

import '../../../provider/network/network_exceptions.dart'
    show NetworkExceptions;
import '../model/edit_leave_model.dart';
import '../model/success_leave_model.dart';

@LazySingleton(as: DashRepo)
class DashApiRepo extends DashRepo {
  final DioClient _dioClient;

  DashApiRepo(this._dioClient);

  @override
  Future<ApiResponse<SuccessLeaveRequest>> fetchLeaveRequest() async {
    try {
      Map<String, dynamic> body = {
        "fromDate": "2025-12-14T18:30:00.000Z",
        "toDate": "2030-01-14T18:30:00.000Z",
        "statusList": [],
        "self": true,
        "branchUuid": "R58J-31H1-ZM5Y-Y2PY",
        "searchKeyword": null,
        "isForCompany": false,
      };
      Response response = await _dioClient.postRequest(
        ApiEndPoints.leaveRequest(),
        body,
      );
      return ApiResponse.success(
        data: SuccessLeaveRequest.fromJson(response.data),
      );
    } catch (e) {
      return ApiResponse.failure(error: NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResponse> cancelLeave({required String leaveId}) async {
    try {
      Response response = await _dioClient.putRequest(
        ApiEndPoints.canelLeave(leaveId: leaveId),
        {},
      );
      return ApiResponse.success(data: response.data);
    } catch (e) {
      return ApiResponse.failure(error: NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResponse<SuccessLeaveAddModel>> addLeave({
    required AddLeaveModel leave,
  }) async {
    try {
      Response response = await _dioClient.postRequest(
        ApiEndPoints.applyLeave,
        leave.toAddJson,
      );
      return ApiResponse.success(
        data: SuccessLeaveAddModel.fromJson(response.data),
      );
    } catch (e) {
      return ApiResponse.failure(error: NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResponse<SuccessLeaveAddModel>> editLeave({
    required EditLeaveModel leave,
  }) async {
    try {
      Response response = await _dioClient.putRequest(
        ApiEndPoints.updateLeave,
        leave.toJson(),
      );
      return ApiResponse.success(
        data: SuccessLeaveAddModel.fromJson(response.data),
      );
    } catch (e) {
      return ApiResponse.failure(error: NetworkExceptions.getDioException(e));
    }
  }
}
