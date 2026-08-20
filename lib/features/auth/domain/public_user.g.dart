// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicUser _$PublicUserFromJson(Map<String, dynamic> json) => _PublicUser(
  id: (json['id'] as num?)?.toInt(),
  email: json['email'] as String,
  nickname: json['nickname'] as String?,
  avatarUrl: json['avatarUrl'] as String?,
  role: json['role'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$PublicUserToJson(_PublicUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatarUrl': instance.avatarUrl,
      'role': instance.role,
      'createdAt': instance.createdAt,
    };
