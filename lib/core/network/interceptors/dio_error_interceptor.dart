import 'package:dio/dio.dart';

import '../../errors/exceptions.dart';

class DioErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: _mapException(err),
        response: err.response,
        type: err.type,
      ),
    );
  }

  Exception _mapException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException();

      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
        return NetworkException();

      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 400:
            return BadRequestException();

          case 401:
            return UnauthorizedException();

          case 404:
            return NotFoundException();

          case 500:
          case 502:
          case 503:
            return ServerException();

          default:
            return ServerException();
        }

      case DioExceptionType.cancel:
        return NetworkException();

      case DioExceptionType.unknown:
        return UnknownException();
    }
  }
}
