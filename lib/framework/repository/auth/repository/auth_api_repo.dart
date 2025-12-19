import 'package:dio/dio.dart';
import 'package:final_kody_test/framework/provider/network/api_end_points.dart';
import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/provider/network/dio/dio_client.dart';
import 'package:final_kody_test/framework/provider/network/network_exceptions.dart';
import 'package:final_kody_test/framework/repository/auth/contracts/auth_repo.dart';
import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepo)
class AuthApiRepo extends AuthRepo {
  final DioClient _dioClient;

  AuthApiRepo(this._dioClient);

  @override
  Future<ApiResponse<SuccessLoginModel>> login({
    required String email,
    required String pass,
  }) async {
    final Map<String, dynamic> body = {"email": email, "password": pass};

    try {
      Response response = await _dioClient.postRequest(
        ApiEndPoints.login,
        body,
      );
      return ApiResponse.success(
        data: SuccessLoginModel.fromJson(response.data),
      );
    } catch (e) {
      return ApiResponse.failure(error: NetworkExceptions.getDioException(e));
    }
  }
}
