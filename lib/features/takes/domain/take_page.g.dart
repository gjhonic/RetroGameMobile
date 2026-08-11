// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TakePage _$TakePageFromJson(Map<String, dynamic> json) => _TakePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Take.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
);

Map<String, dynamic> _$TakePageToJson(_TakePage instance) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'totalPages': instance.totalPages,
};
