import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_user.freezed.dart';
part 'public_user.g.dart';

/// Публичные данные пользователя — ответ POST /api/register и
/// GET /api/cabinet/profile бэкенда RetroGame.
@freezed
abstract class PublicUser with _$PublicUser {
  const factory PublicUser({
    int? id,
    required String email,
    required String nickname,
    String? avatarUrl,
    required String role,
    required String createdAt,
  }) = _PublicUser;

  factory PublicUser.fromJson(Map<String, dynamic> json) =>
      _$PublicUserFromJson(json);
}
