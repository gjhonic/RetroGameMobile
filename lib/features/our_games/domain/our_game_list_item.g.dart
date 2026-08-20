// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'our_game_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OurGameListItem _$OurGameListItemFromJson(Map<String, dynamic> json) =>
    _OurGameListItem(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      slug: json['slug'] as String,
      status: json['status'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      currentVersion: json['currentVersion'] as String?,
      releaseDate: json['releaseDate'] as String?,
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$OurGameListItemToJson(_OurGameListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'status': instance.status,
      'coverImageUrl': instance.coverImageUrl,
      'currentVersion': instance.currentVersion,
      'releaseDate': instance.releaseDate,
      'genres': instance.genres,
    };
