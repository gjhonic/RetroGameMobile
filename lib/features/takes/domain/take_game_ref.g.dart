// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_game_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TakeGameRef _$TakeGameRefFromJson(Map<String, dynamic> json) => _TakeGameRef(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  slug: json['slug'] as String,
);

Map<String, dynamic> _$TakeGameRefToJson(_TakeGameRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
    };
