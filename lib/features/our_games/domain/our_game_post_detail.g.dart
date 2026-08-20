// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'our_game_post_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OurGamePostDetail _$OurGamePostDetailFromJson(Map<String, dynamic> json) =>
    _OurGamePostDetail(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      shortDescription: json['shortDescription'] as String,
      fullDescription: json['fullDescription'] as String,
      type: json['type'] as String?,
      imageUrl: json['imageUrl'] as String?,
      postedAt: json['postedAt'] as String,
      author: json['author'] == null
          ? null
          : OurGamePostAuthor.fromJson(json['author'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OurGamePostDetailToJson(_OurGamePostDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'shortDescription': instance.shortDescription,
      'fullDescription': instance.fullDescription,
      'type': instance.type,
      'imageUrl': instance.imageUrl,
      'postedAt': instance.postedAt,
      'author': instance.author,
    };
