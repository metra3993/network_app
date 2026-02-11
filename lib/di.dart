import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/dio_client.dart';
import 'core/interceptors/auth_interceptor.dart';
import 'data/api_ninjas_api.dart';
import 'features/store.dart';


final sl = GetIt.I;

const _prefTokenKey = 'api_ninjas_token';

Future<void> setupDI() async {
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  // Хранилище состояния
  sl.registerSingleton<Store>(Store());

  // Provider токена
  Future<String?> getToken() async {
    return sl<SharedPreferences>().getString(_prefTokenKey);
  }

  sl.registerSingleton<AuthInterceptor>(
    AuthInterceptor(getToken: getToken),
  );

  // Dio клиент
  sl.registerSingleton<DioClient>(
    DioClient(
      baseUrl: 'https://api.api-ninjas.com',
      authInterceptor: sl<AuthInterceptor>(),
    ),
  );

  // API слой
  sl.registerSingleton<ApiNinjasApi>(
    ApiNinjasApi(sl<DioClient>().dio),
  );
}

/// Утилиты для записи токена (API Key) из UI
Future<void> saveApiToken(String token) async {
  await sl<SharedPreferences>().setString(_prefTokenKey, token.trim());
}

String? readApiToken() {
  return sl<SharedPreferences>().getString(_prefTokenKey);
}
