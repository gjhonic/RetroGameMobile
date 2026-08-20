import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ключ SharedPreferences для JWT текущей сессии — пишет/читает
/// `features/auth/data/auth_repository.dart` (POST /api/login).
const authTokenPrefsKey = 'auth_token';

/// Добавляет `Authorization: Bearer <token>` ко всем запросам, если
/// пользователь вошёл — нужен для `Api/Cabinet/*`, а также для персонализации
/// части `Api/Public` (`myFavorite`/`myReaction` и т.п.). Из-за этого
/// истёкший токен ломает 401-кой даже обычные публичные запросы (например
/// `/api/our-games`) — бэкенд проверяет Bearer-токен глобально, если он есть.
class AuthInterceptor extends Interceptor {
  /// Регистрируется `AuthController` (`features/auth`), чтобы сбросить
  /// in-memory состояние входа при истёкшем токене — `core/network` не
  /// должен напрямую знать о Riverpod-провайдерах фичи.
  static void Function()? onTokenExpired;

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

  /// Стухший токен сам по себе не восстановится — чистим его, чтобы
  /// следующий запрос (повтор/pull-to-refresh) ушёл уже без Authorization и
  /// не падал повторно на публичных эндпоинтах.
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401 &&
        err.requestOptions.headers.containsKey('Authorization')) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(authTokenPrefsKey);
      onTokenExpired?.call();
    }
    handler.next(err);
  }
}
