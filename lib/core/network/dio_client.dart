import 'package:dio/dio.dart';

import 'ihttp_client.dart';
import 'interceptors/dio_error_interceptor.dart';

class DioClient implements IHttpClient {
  DioClient(
    this._dio,
    this.errorInterceptor,
  ) {
    // Base Options
    _dio.options = BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      contentType: 'application/json',
    );

    // Dio Interceptors
    _dio.interceptors.addAll([
      errorInterceptor,
    ]);
  }

  final Dio _dio;
  final DioErrorInterceptor errorInterceptor;

  @override
  Future<K> get<K>(
    String url, {
    Map? params,
    Map? headers,
  }) async {
    final response = await _dio.get(
      url,
      queryParameters: params?.cast(),
      options: Options(headers: headers?.cast()),
    );

    return response.data as K;
  }

  @override
  Future<K> post<K>(
    String url, {
    dynamic body,
    Map? headers,
  }) async {
    final response = await _dio.post(
      url,
      data: body,
      options: Options(headers: headers?.cast()),
    );

    return response.data as K;
  }
}
