import 'package:dio/dio.dart';

/// Интерцептор, который автоматически добавляет токен (API key) в заголовок.
/// Для api-ninjas нужен заголовок: X-Api-Key: <API_KEY>
class AuthInterceptor extends Interceptor {
  final Future<String?> Function() getToken;

  AuthInterceptor({required this.getToken});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await getToken();
    if (token != null && token.trim().isNotEmpty) {
      options.headers['X-Api-Key'] = token.trim();
    }
    handler.next(options);
  }
}
