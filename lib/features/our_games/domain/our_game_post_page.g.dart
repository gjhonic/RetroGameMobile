// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'our_game_post_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OurGamePostPage _$OurGamePostPageFromJson(Map<String, dynamic> json) =>
    _OurGamePostPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => OurGamePost.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$OurGamePostPageToJson(_OurGamePostPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'totalPages': instance.totalPages,
    };
