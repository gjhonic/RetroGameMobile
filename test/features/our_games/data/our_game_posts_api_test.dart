import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:retrogame_mobile/features/our_games/data/our_game_posts_api.dart';

void main() {
  late Dio dio;
  late DioAdapter adapter;
  late OurGamePostsApi api;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://retrogame.test'));
    adapter = DioAdapter(dio: dio);
    dio.httpClientAdapter = adapter;
    api = OurGamePostsApi(dio);
  });

  group('OurGamePostsApi.fetchPosts', () {
    test('sends game id and page as filters[game]/page query params', () async {
      adapter.onGet(
        '/api/our-game-posts',
        (server) => server.reply(200, {
          'items': [],
          'total': 0,
          'page': 2,
          'totalPages': 1,
        }),
        queryParameters: {'page': 2, 'filters[game]': 7},
      );

      final page = await api.fetchPosts(gameId: 7, page: 2);

      expect(page.page, 2);
    });

    test('defaults to page 1 when not specified', () async {
      adapter.onGet(
        '/api/our-game-posts',
        (server) => server.reply(200, {
          'items': [],
          'total': 0,
          'page': 1,
          'totalPages': 1,
        }),
        queryParameters: {'page': 1, 'filters[game]': 7},
      );

      final page = await api.fetchPosts(gameId: 7);

      expect(page.page, 1);
    });
  });

  group('OurGamePostsApi.fetchPost', () {
    test(
      'requests GET /api/our-game-posts/{id} and parses fullDescription',
      () async {
        adapter.onGet(
          '/api/our-game-posts/10',
          (server) => server.reply(200, {
            'id': 10,
            'title': 'Новость',
            'shortDescription': '<p>Кратко</p>',
            'fullDescription': '<p>Полный текст</p>',
            'postedAt': '2026-08-01T12:00:00Z',
          }),
        );

        final post = await api.fetchPost(10);

        expect(post.fullDescription, '<p>Полный текст</p>');
      },
    );
  });
}
