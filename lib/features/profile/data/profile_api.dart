import 'package:dio/dio.dart';

import '../../auth/domain/public_user.dart';

/// Обёртка над `/api/cabinet/profile` бэкенда RetroGame (JWT, ROLE_USER) —
/// данные текущего пользователя, смена пароля, загрузка аватара.
class ProfileApi {
  ProfileApi(this._dio);

  final Dio _dio;

  Future<PublicUser> fetchProfile() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/cabinet/profile',
    );
    return PublicUser.fromJson(response.data!);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _dio.patch<Map<String, dynamic>>(
      '/api/cabinet/profile/password',
      data: {'currentPassword': currentPassword, 'newPassword': newPassword},
    );
  }

  /// [filePath] — путь к файлу на устройстве (см. `image_picker`). Требования
  /// бэкенда: JPG/PNG, не больше 400×400px и 2 МБ.
  Future<PublicUser> uploadAvatar(String filePath) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/cabinet/profile/avatar',
      data: FormData.fromMap({
        'avatar': await MultipartFile.fromFile(filePath),
      }),
    );
    return PublicUser.fromJson(response.data!);
  }
}
