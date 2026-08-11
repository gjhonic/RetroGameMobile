// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GamePage _$GamePageFromJson(Map<String, dynamic> json) => _GamePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => GameListItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
);

Map<String, dynamic> _$GamePageToJson(_GamePage instance) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'totalPages': instance.totalPages,
};
