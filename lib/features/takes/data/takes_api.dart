import 'package:dio/dio.dart';

import '../domain/take.dart';
import '../domain/take_page.dart';

/// Обёртка над `/api/takes` (публично, без авторизации) и
/// `/api/cabinet/takes` (JWT, ROLE_USER) бэкенда RetroGame.
class TakesApi {
  TakesApi(this._dio);

  final Dio _dio;

  /// GET /api/takes. Без [gameId] — общая лента всех тэйков (сортировка
  /// бэкендом только по дате, MVP), используется лентой активности, чтобы
  /// найти тэйки текущего пользователя (см. `activityFeedProvider`).
  Future<TakePage> fetchTakes({int? gameId, int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/takes',
      queryParameters: {'page': page, 'filters[game]': ?gameId},
    );
    return TakePage.fromJson(response.data!);
  }

  /// Тэйки конкретной игры (первая страница) — используется карточкой игры.
  Future<List<Take>> fetchTakesForGame(int gameId) async {
    return (await fetchTakes(gameId: gameId)).items;
  }

  /// POST /api/cabinet/takes.
  Future<Take> createTake({required int gameId, required String text}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/cabinet/takes',
      data: {'gameId': gameId, 'text': text},
    );
    return Take.fromJson(response.data!);
  }
}
