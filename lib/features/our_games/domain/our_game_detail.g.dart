// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'our_game_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OurGameDetail _$OurGameDetailFromJson(Map<String, dynamic> json) =>
    _OurGameDetail(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      slug: json['slug'] as String,
      status: json['status'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      bannerImageUrl: json['bannerImageUrl'] as String?,
      currentVersion: json['currentVersion'] as String?,
      releaseDate: json['releaseDate'] as String?,
      description: json['description'] as String?,
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      screenshotUrls:
          (json['screenshotUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$OurGameDetailToJson(_OurGameDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'status': instance.status,
      'coverImageUrl': instance.coverImageUrl,
      'bannerImageUrl': instance.bannerImageUrl,
      'currentVersion': instance.currentVersion,
      'releaseDate': instance.releaseDate,
      'description': instance.description,
      'genres': instance.genres,
      'screenshotUrls': instance.screenshotUrls,
    };
