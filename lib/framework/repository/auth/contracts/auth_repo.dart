import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/repository/auth/model/success_login_model.dart';

abstract class AuthRepo {
  Future<ApiResponse<SuccessLoginModel>> login({
    required String email,
    required String pass,
  });
}
