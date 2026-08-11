import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_filters_reference.freezed.dart';
part 'game_filters_reference.g.dart';

/// Пара id/название — жанр или платформа из GET /api/games/filters.
@freezed
abstract class NamedOption with _$NamedOption {
  const factory NamedOption({required int id, required String name}) =
      _NamedOption;

  factory NamedOption.fromJson(Map<String, dynamic> json) =>
      _$NamedOptionFromJson(json);
}

/// Справочные данные для формы фильтров каталога.
@freezed
abstract class GameFiltersReference with _$GameFiltersReference {
  const factory GameFiltersReference({
    @Default([]) List<NamedOption> genres,
    @Default([]) List<NamedOption> platforms,
    int? releaseYearMin,
    int? releaseYearMax,
  }) = _GameFiltersReference;

  factory GameFiltersReference.fromJson(Map<String, dynamic> json) =>
      _$GameFiltersReferenceFromJson(json);
}
