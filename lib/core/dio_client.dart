import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'interceptors/auth_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient({
    required String baseUrl,
    required AuthInterceptor authInterceptor,
  }) : dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 12),
            receiveTimeout: const Duration(seconds: 12),
            sendTimeout: const Duration(seconds: 12),
            headers: {
              'Accept': 'application/json',
            },
          ),
        ) {
    // 1) Добавляем свой интерцептор с токеном
    dio.interceptors.add(authInterceptor);

    // 2) Логгер запросов/ответов (pretty_dio_logger)
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 120,
      ),
    );
  }
}
