import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:retrogame_mobile/features/our_games/data/our_games_api.dart';

void main() {
  late Dio dio;
  late DioAdapter adapter;
  late OurGamesApi api;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://retrogame.test'));
    adapter = DioAdapter(dio: dio);
    dio.httpClientAdapter = adapter;
    api = OurGamesApi(dio);
  });

  group('OurGamesApi.fetchOurGames', () {
    test('requests GET /api/our-games and parses the items list', () async {
      adapter.onGet(
        '/api/our-games',
        (server) => server.reply(200, {
          'items': [
            {'id': 1, 'name': 'Retro Quest', 'slug': 'retro-quest'},
            {'id': 2, 'name': 'Another Game', 'slug': 'another-game'},
          ],
        }),
      );

      final games = await api.fetchOurGames();

      expect(games, hasLength(2));
      expect(games.first.slug, 'retro-quest');
    });
  });

  group('OurGamesApi.fetchOurGameDetail', () {
    test(
      'requests GET /api/our-games/{slug} and parses the response',
      () async {
        adapter.onGet(
          '/api/our-games/retro-quest',
          (server) => server.reply(200, {
            'id': 1,
            'name': 'Retro Quest',
            'slug': 'retro-quest',
          }),
        );

        final detail = await api.fetchOurGameDetail('retro-quest');

        expect(detail.id, 1);
        expect(detail.name, 'Retro Quest');
      },
    );
  });
}
