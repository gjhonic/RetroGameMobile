import 'package:dio/dio.dart';

import '../domain/our_game_post_detail.dart';
import '../domain/our_game_post_page.dart';

/// Обёртка над публичным JSON API новостей по своим играм
/// (/api/our-game-posts) бэкенда RetroGame.
class OurGamePostsApi {
  OurGamePostsApi(this._dio);

  final Dio _dio;

  Future<OurGamePostPage> fetchPosts({
    required int gameId,
    int page = 1,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/our-game-posts',
      queryParameters: {'page': page, 'filters[game]': gameId},
    );
    return OurGamePostPage.fromJson(response.data!);
  }

  /// `/api/our-game-posts` (список) отдаёт только `shortDescription` —
  /// полный текст (`fullDescription`) есть только в детальном ответе.
  Future<OurGamePostDetail> fetchPost(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/our-game-posts/$id',
    );
    return OurGamePostDetail.fromJson(response.data!);
  }
}
