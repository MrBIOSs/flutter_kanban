import 'package:dio/dio.dart';
import 'package:web_kanban/core/network/api_error.dart';
import 'package:web_kanban/core/utils/app_logger.dart';

class ApiInterceptor extends Interceptor {
  ApiInterceptor({
    required this.dio,
    this.maxRetries = 2,
    this.retryDelay = const Duration(milliseconds: 500),
  });

  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  static const _retryCountKey = 'retryCount';

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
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
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final apiError = ApiErrorFactory.fromDioException(err);

    final int currentRetry = err.requestOptions.extra[_retryCountKey] as int? ?? 0;
    final bool canRetry = currentRetry < maxRetries && apiError.isRecoverable;

    if (canRetry) {
      AppLogger.instance.warning('[Retry] Попытка ${currentRetry + 1} для ${err.requestOptions.path}');

      await Future<void>.delayed(retryDelay);

      final options = err.requestOptions;
      options.extra[_retryCountKey] = currentRetry + 1;

      try {
        final response = await dio.fetch<dynamic>(options);
        return handler.resolve(response);
      } on DioException catch (e) {
        return super.onError(e, handler);
      }
    }

    return handler.next(err.copyWith(error: apiError));
  }
}