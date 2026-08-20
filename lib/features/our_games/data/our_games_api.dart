import 'package:dio/dio.dart';

import '../domain/our_game_detail.dart';
import '../domain/our_game_list_item.dart';

/// Обёртка над публичным JSON API своих игр (/api/our-games) бэкенда RetroGame.
class OurGamesApi {
  OurGamesApi(this._dio);

  final Dio _dio;

  /// GET /api/our-games. В отличие от /api/games — плоский список без
  /// пагинации (см. `.claude/rules/api.md`: сверяться со схемой, а не
  /// угадывать по фронтенду сайта).
  Future<List<OurGameListItem>> fetchOurGames() async {
    final response = await _dio.get<Map<String, dynamic>>('/api/our-games');
    final items = response.data!['items'] as List;
    return items
        .map((item) => OurGameListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<OurGameDetail> fetchOurGameDetail(String slug) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/our-games/$slug',
    );
    return OurGameDetail.fromJson(response.data!);
  }
}
