import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../domain/game_detail.dart';
import '../domain/game_filters_reference.dart';
import '../domain/game_page.dart';
import '../domain/game_query.dart';
import 'games_api.dart';

final gamesApiProvider = Provider<GamesApi>((ref) {
  return GamesApi(ref.watch(apiClientProvider));
});

/// Список игр для текущего [GameQuery]. Кэшируется Riverpod по значению query.
final gamesPageProvider = FutureProvider.family<GamePage, GameQuery>((
  ref,
  query,
) {
  return ref.watch(gamesApiProvider).fetchGames(query);
});

final gameFiltersProvider = FutureProvider<GameFiltersReference>((ref) {
  return ref.watch(gamesApiProvider).fetchFilters();
});

final gameDetailProvider = FutureProvider.family<GameDetail, String>((
  ref,
  slug,
) {
  return ref.watch(gamesApiProvider).fetchGameDetail(slug);
});
