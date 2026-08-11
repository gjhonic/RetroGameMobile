import 'package:dio/dio.dart';

import '../domain/auth_token.dart';
import '../domain/public_user.dart';

/// Обёртка над публичными эндпоинтами входа/регистрации бэкенда RetroGame.
class AuthApi {
  AuthApi(this._dio);

  final Dio _dio;

  /// POST /api/login. Запрос перехватывает firewall `api_login` (json_login)
  /// раньше, чем дошёл бы до контроллера — см. `.claude/rules/api.md`.
  Future<AuthToken> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/login',
      data: {'email': email, 'password': password},
    );
    return AuthToken.fromJson(response.data!);
  }

  /// POST /api/register. Не выдаёт JWT — после регистрации нужно отдельно
  /// вызвать [login] с теми же данными.
  Future<PublicUser> register({
    required String email,
    required String password,
    required String nickname,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/register',
      data: {'email': email, 'password': password, 'nickname': nickname},
    );
    return PublicUser.fromJson(response.data!);
  }
}
