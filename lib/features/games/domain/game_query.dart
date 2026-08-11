import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_query.freezed.dart';

enum GameSortField { popularity, metacriticScore, releaseYear, name }

enum SortDirection { asc, desc }

/// Параметры запроса списка игр — маппятся на query-параметры GET /api/games.
@freezed
abstract class GameQuery with _$GameQuery {
  const factory GameQuery({
    @Default(1) int page,
    String? name,
    int? genreId,
    int? platformId,
    int? releaseYearFrom,
    int? releaseYearTo,
    @Default(GameSortField.popularity) GameSortField sortBy,
    @Default(SortDirection.desc) SortDirection sortDir,
  }) = _GameQuery;
}
