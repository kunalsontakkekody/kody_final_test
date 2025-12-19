import 'package:dio/dio.dart';
import 'package:final_kody_test/framework/provider/network/dio/network_interceptor.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../provider/network/dio/dio_client.dart';

@module
abstract class NetworkModule {
  @LazySingleton(env: [Environment.dev])
  DioClient getDebugDioClient() {
    final Dio dio = Dio(
      BaseOptions(
        baseUrl: "http://cloud1.kodyinfotech.com:9000/hrms",
        responseType: ResponseType.json,
        contentType: Headers.jsonContentType,
      ),
    );
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
        ),
      );
    }
    dio.interceptors.add(networkInterceptor());
    final DioClient client = DioClient(dio);
    return client;
  }
}
