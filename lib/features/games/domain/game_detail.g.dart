// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameDetail _$GameDetailFromJson(Map<String, dynamic> json) => _GameDetail(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  slug: json['slug'] as String,
  coverImageUrl: json['coverImageUrl'] as String?,
  screenshotUrls:
      (json['screenshotUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  description: json['description'] as String?,
  rating: (json['rating'] as num?)?.toDouble(),
  metacriticScore: (json['metacriticScore'] as num?)?.toInt(),
  popularity: (json['popularity'] as num?)?.toInt(),
  releaseDate: json['releaseDate'] as String?,
  developers:
      (json['developers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  publishers:
      (json['publishers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  genres:
      (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  platforms:
      (json['platforms'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$GameDetailToJson(_GameDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'coverImageUrl': instance.coverImageUrl,
      'screenshotUrls': instance.screenshotUrls,
      'description': instance.description,
      'rating': instance.rating,
      'metacriticScore': instance.metacriticScore,
      'popularity': instance.popularity,
      'releaseDate': instance.releaseDate,
      'developers': instance.developers,
      'publishers': instance.publishers,
      'genres': instance.genres,
      'platforms': instance.platforms,
    };
