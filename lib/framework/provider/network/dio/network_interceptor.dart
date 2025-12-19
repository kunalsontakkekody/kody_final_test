import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:final_kody_test/ui/utils/const/app_enums.dart';
import 'package:final_kody_test/ui/utils/widgets/app_snack_bar.dart';
import '../api_end_points.dart';
import 'common_error_model.dart';
import '../network_exceptions.dart';

InterceptorsWrapper networkInterceptor() {
  CancelToken cancelToken = CancelToken();
  return InterceptorsWrapper(
    onRequest: (request, handler) {
      List<String> apiEndPointWhereTokenNotRequired = [ApiEndPoints.login];
      for (var apiEndPoint in apiEndPointWhereTokenNotRequired) {
        if (request.uri.path == (apiEndPoint)) {
          request.headers.remove('Authorization');
        }
      }
      request.cancelToken = cancelToken;
      handler.next(request);
    },
    onResponse: (response, handler) {
      List<String> whiteListAPIs = [];
      try {
        if ((!whiteListAPIs.contains(response.realUri.path)) &&
            (response.data is Map ||
                (response.data is String &&
                    response.data.toString().isNotEmpty))) {
          CommonErrorModel commonModel = CommonErrorModel.fromJson(
            jsonDecode(response.toString()),
          );
          if (commonModel.status != ApiEndPoints.apiStatus_200) {
            //
          }
        }
        handler.next(response);
      } catch (e, s) {
        //showLog('$stacktrace $s');
        handler.reject(
          DioException(
            requestOptions: response.requestOptions,
            response: response,
            error: const NetworkExceptions.unexpectedError(),
          ),
          false,
        );
      }
    },
    onError: (error, handler) {
      final response = error.response;
      List<String> whiteListAPIs = [];
      try {
        if ((!whiteListAPIs.contains(response?.realUri.path)) &&
            (response?.data is Map ||
                (response?.data is String &&
                    response!.data.toString().isNotEmpty))) {
          CommonErrorModel commonModel = commonErrorModelFromJson(
            response.toString(),
          );
          if (commonModel.status != ApiEndPoints.apiStatus_200) {
            //
            String msg =
                commonModel.message ?? commonModel.errorMessage ?? "error";
            AppSnackBar.showMyCustomSnackBar(
              txt: msg,
              snackInfo: SnackInfoEnum.failure,
            );
            handler.reject(error);
          }
        }
        handler.next(error);
      } catch (e, s) {
        //showLog('$stacktrace $s');
        handler.reject(
          DioException(
            requestOptions: response!.requestOptions,
            response: response,
            error: const NetworkExceptions.unexpectedError(),
          ),
        );
      }
      handler.next(error);
    },
  );
}
