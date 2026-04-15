import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

import 'package:web_kanban/core/network/api_interceptor.dart';
import 'package:web_kanban/core/utils/app_logger.dart';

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

    _dio.interceptors.add(TalkerDioLogger(talker: AppLogger.instance));
    _dio.interceptors.add(ApiInterceptor(dio: _dio));
  }

  late final Dio _dio;

  Dio get dio => _dio;

  Future<Response<dynamic>> postForm(String path, Map<String, dynamic> fields) async {
    return _dio.post(
      path,
      data: fields,
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        responseType: ResponseType.json,
      ),
    );
  }

  void cancelRequests() {
    _dio.close(force: true);
  }
}