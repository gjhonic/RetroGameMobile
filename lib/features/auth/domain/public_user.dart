import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_user.freezed.dart';
part 'public_user.g.dart';

/// Публичные данные пользователя — ответ POST /api/register и
/// GET /api/cabinet/profile бэкенда RetroGame. `nickname` в БД допускает
/// `null` (например, у неполностью заведённых аккаунтов) — на UI
/// подставляется значение по умолчанию, см. [displayName].
@freezed
abstract class PublicUser with _$PublicUser {
  const factory PublicUser({
    int? id,
    required String email,
    String? nickname,
    String? avatarUrl,
    required String role,
    required String createdAt,
  }) = _PublicUser;

  factory PublicUser.fromJson(Map<String, dynamic> json) =>
      _$PublicUserFromJson(json);
}

extension PublicUserX on PublicUser {
  String get displayName =>
      (nickname != null && nickname!.isNotEmpty) ? nickname! : 'Пользователь';
}
