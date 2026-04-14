import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:web_kanban/core/network/api_error.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('[API] ${options.method.toUpperCase()} ${options.path}');
      if (options.data != null) {
        debugPrint('[API] Body: ${options.data}');
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('[API] ${response.statusCode} OK');
    }

    if (response.statusCode != null && response.statusCode! >= 400) {
      return handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        ),
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final apiError = ApiErrorFactory.fromDioException(err);

    if (kDebugMode) {
      debugPrint('[API] ${apiError.runtimeType}: ${apiError.message}');
      if (apiError.technicalDetails != null) {
        debugPrint('[API] Details: ${apiError.technicalDetails}');
      }
    }

    return handler.next(err.copyWith(error: apiError));
  }
}