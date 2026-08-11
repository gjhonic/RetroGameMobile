// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameListItem _$GameListItemFromJson(Map<String, dynamic> json) =>
    _GameListItem(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      slug: json['slug'] as String,
      coverImageUrl: json['coverImageUrl'] as String?,
      description: json['description'] as String?,
      metacriticScore: (json['metacriticScore'] as num?)?.toInt(),
      popularity: (json['popularity'] as num?)?.toInt(),
      releaseYear: json['releaseYear'] as String?,
    );

Map<String, dynamic> _$GameListItemToJson(_GameListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'coverImageUrl': instance.coverImageUrl,
      'description': instance.description,
      'metacriticScore': instance.metacriticScore,
      'popularity': instance.popularity,
      'releaseYear': instance.releaseYear,
    };
