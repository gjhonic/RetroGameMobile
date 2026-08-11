// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_filters_reference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NamedOption _$NamedOptionFromJson(Map<String, dynamic> json) =>
    _NamedOption(id: (json['id'] as num).toInt(), name: json['name'] as String);

Map<String, dynamic> _$NamedOptionToJson(_NamedOption instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_GameFiltersReference _$GameFiltersReferenceFromJson(
  Map<String, dynamic> json,
) => _GameFiltersReference(
  genres:
      (json['genres'] as List<dynamic>?)
          ?.map((e) => NamedOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  platforms:
      (json['platforms'] as List<dynamic>?)
          ?.map((e) => NamedOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  releaseYearMin: (json['releaseYearMin'] as num?)?.toInt(),
  releaseYearMax: (json['releaseYearMax'] as num?)?.toInt(),
);

Map<String, dynamic> _$GameFiltersReferenceToJson(
  _GameFiltersReference instance,
) => <String, dynamic>{
  'genres': instance.genres,
  'platforms': instance.platforms,
  'releaseYearMin': instance.releaseYearMin,
  'releaseYearMax': instance.releaseYearMax,
};
