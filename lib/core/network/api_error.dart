import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

sealed class ApiError implements Exception {
  const ApiError({
    required this.message,
    this.statusCode,
    this.technicalDetails,
  });

  final String message;
  final int? statusCode;
  final String? technicalDetails;

  bool get isRecoverable => switch (this) {
    NetworkApiError() => true,
    ServerApiError(:final statusCode) => statusCode != null && statusCode >= 500,
    _ => false,
  };

  R when<R>({
    required R Function() unauthorized,
    required R Function() forbidden,
    required R Function() notFound,
    required R Function(String details) badRequest,
    required R Function(int? code) serverError,
    required R Function() networkError,
    required R Function(String details) unknown,
  }) {
    return switch (this) {
      UnauthorizedApiError() => unauthorized(),
      ForbiddenApiError() => forbidden(),
      NotFoundApiError() => notFound(),
      BadRequestApiError(:final details) => badRequest(details),
      ServerApiError(:final statusCode) => serverError(statusCode),
      NetworkApiError() => networkError(),
      UnknownApiError(:final details) => unknown(details),
    };
  }

  @override
  String toString() => 'ApiError[$runtimeType]: $message${technicalDetails != null ? ' ($technicalDetails)' : ''}';
}

final class UnauthorizedApiError extends ApiError {
  const UnauthorizedApiError() : super(message: 'Сессия истекла. Требуется повторная авторизация.');
}

final class ForbiddenApiError extends ApiError {
  const ForbiddenApiError() : super(message: 'Доступ запрещён. Недостаточно прав.');
}

final class NotFoundApiError extends ApiError {
  const NotFoundApiError() : super(message: 'Ресурс не найден.');
}

final class BadRequestApiError extends ApiError {
  const BadRequestApiError(this.details) : super(message: 'Некорректные данные', technicalDetails: details);
  final String details;
}

final class ServerApiError extends ApiError {
  const ServerApiError({super.statusCode, super.technicalDetails})
      : super(message: 'Ошибка сервера. Попробуйте позже.');
}

final class NetworkApiError extends ApiError {
  const NetworkApiError({super.message = 'Ошибка сети. Проверьте подключение.'});
}

final class UnknownApiError extends ApiError {
  const UnknownApiError(this.details) : super(message: 'Непредвиденная ошибка', technicalDetails: details);
  final String details;
}

extension ApiErrorFactory on ApiError {
  static ApiError fromDioException(DioException e) {
    if (kDebugMode) {
      debugPrint('[DioException] Type: ${e.type}, Message: ${e.message}');
      if (e.response != null) {
        debugPrint('[DioException] Response: ${e.response?.data}');
      }
    }

    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const NetworkApiError(message: 'Превышено время ожидания ответа'),

      DioExceptionType.badCertificate ||
      DioExceptionType.connectionError => const NetworkApiError(),

      DioExceptionType.badResponse => _fromResponse(e.response!),

      DioExceptionType.cancel => const UnknownApiError('Request cancelled'),

      _ => UnknownApiError('Dio error: ${e.type} - ${e.message}'),
    };
  }

  static ApiError _fromResponse(Response<dynamic> response) {
    final status = response.statusCode;
    final data = response.data;
    final serverMessage = switch (data) {
      final Map<String, dynamic> map when map['message'] is String => map['message'] as String,
      final Map<String, dynamic> map when map['error'] is String => map['error'] as String,
      final String statusCode => statusCode,
      _ => 'Ошибка $status',
    };

    return switch (status!) {
      401 => const UnauthorizedApiError(),
      403 => const ForbiddenApiError(),
      404 => const NotFoundApiError(),
      >= 400 && < 500 => BadRequestApiError(serverMessage),
      >= 500 => ServerApiError(statusCode: status, technicalDetails: serverMessage),
      _ => UnknownApiError('Unexpected status $status: $serverMessage'),
    };
  }
}