import 'package:dio/dio.dart';

import '../../../utils/session.dart';

class DioClient {
  final Dio _dio;

  const DioClient(this._dio);

  Future<dynamic> getRequest(String endPoint) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }

    return await _dio.get(endPoint);
  }

  Future<dynamic> postRequest(
    String endPoint,
    Map<String, dynamic> requestBody,
  ) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }
    return await _dio.post(endPoint, data: requestBody);
  }

  Future<dynamic> postRequestFormData(
    String endPoint,
    FormData requestBody,
  ) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }
    return await _dio.post(endPoint, data: requestBody);
  }

  Future<dynamic> putRequest(
    String endPoint,
    Map<String, dynamic> requestBody,
  ) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }
    return await _dio.put(endPoint, data: requestBody);
  }

  Future<dynamic> putRequestFormData(
    String endPoint,
    FormData requestBody,
  ) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }
    return await _dio.put(endPoint, data: requestBody);
  }

  Future<dynamic> deleteRequest(
    String endPoint,
    Map<String, dynamic> requestBody,
  ) async {
    if (Session.accessToken != null) {
      _dio.options.headers.addAll({
        "Authorization": "Bearer ${Session.accessToken}",
      });
    }
    return await _dio.delete(endPoint, data: requestBody);
  }
}
