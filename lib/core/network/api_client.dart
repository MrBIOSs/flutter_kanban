import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:web_kanban/core/network/api_error.dart';
import 'package:web_kanban/core/network/api_interceptor.dart';

class ApiClient {
  ApiClient() {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://api.dev.kpi-drive.ru',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Authorization': 'Bearer 5c3964b8e3ee4755f2cc0febb851e2f8',
        'Content-Type': 'application/x-www-form-urlencoded',
        'X-Requested-With': 'XMLHttpRequest',
      },
      validateStatus: (status) => status != null && status < 500,
    ));

    _dio.interceptors.add(ApiInterceptor());
  }

  late final Dio _dio;

  static const _maxRetries = 2;
  static const _retryDelay = Duration(milliseconds: 500);

  Future<Response<dynamic>> postForm(String path, Map<String, dynamic> fields) async {
    return _withRetry(() => _dio.post(
      path,
      data: fields,
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        responseType: ResponseType.json,
      ),
    ));
  }

  Future<T> _withRetry<T>(Future<T> Function() operation) async {
    Object? lastError;

    for (var i = 0; i <= _maxRetries; i++) {
      if (i > 0) await Future<void>.delayed(_retryDelay);

      lastError = await _tryOperation(operation);
      if (lastError == null) return lastError as T;

      if (lastError is ApiError && !lastError.isRecoverable) {
        throw lastError;
      }

      if (kDebugMode) {
        debugPrint('[Retry] Попытка ${i + 1} провалена: $lastError');
      }
    }

    throw lastError!;
  }

  Future<Object?> _tryOperation<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiError catch (e) {
      return e;
    } on DioException catch (e) {
      return ApiErrorFactory.fromDioException(e);
    } catch (e) {
      return UnknownApiError(e.toString());
    }
  }

  void cancelRequests() {
    _dio.close(force: true);
  }
}