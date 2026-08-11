import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ключ SharedPreferences для JWT текущей сессии — пишет/читает
/// `features/auth/data/auth_repository.dart` (POST /api/login).
const authTokenPrefsKey = 'auth_token';

/// Добавляет `Authorization: Bearer <token>` ко всем запросам, если
/// пользователь вошёл — нужен для `Api/Cabinet/*` бэкенда RetroGame.
class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(authTokenPrefsKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
