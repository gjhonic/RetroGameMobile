import 'package:dio/dio.dart';

import '../domain/game_detail.dart';
import '../domain/game_filters_reference.dart';
import '../domain/game_page.dart';
import '../domain/game_query.dart';

/// Обёртка над публичным JSON API каталога игр (/api/games) бэкенда RetroGame.
class GamesApi {
  GamesApi(this._dio);

  final Dio _dio;

  Future<GamePage> fetchGames(GameQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/games',
      queryParameters: _queryParams(query),
    );
    return GamePage.fromJson(response.data!);
  }

  Future<GameFiltersReference> fetchFilters() async {
    final response = await _dio.get<Map<String, dynamic>>('/api/games/filters');
    return GameFiltersReference.fromJson(response.data!);
  }

  Future<GameDetail> fetchGameDetail(String slug) async {
    final response = await _dio.get<Map<String, dynamic>>('/api/games/$slug');
    return GameDetail.fromJson(response.data!);
  }

  /// Symfony читает вложенные фильтры как `filters[name]=...`, а Dio не умеет
  /// сериализовать вложенные Map в PHP-нотацию — ключи собираются вручную.
  Map<String, dynamic> _queryParams(GameQuery query) {
    return {
      'page': query.page,
      'sortBy': query.sortBy.name,
      'sortDir': query.sortDir.name,
      if (query.name != null && query.name!.isNotEmpty)
        'filters[name]': query.name,
      if (query.genreId != null) 'filters[genre]': query.genreId,
      if (query.platformId != null) 'filters[platform]': query.platformId,
      if (query.releaseYearFrom != null)
        'filters[releaseYearFrom]': query.releaseYearFrom,
      if (query.releaseYearTo != null)
        'filters[releaseYearTo]': query.releaseYearTo,
    };
  }
}
