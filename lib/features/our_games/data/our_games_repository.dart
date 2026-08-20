import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../domain/our_game_detail.dart';
import '../domain/our_game_list_item.dart';
import '../domain/our_game_post_detail.dart';
import '../domain/our_game_post_page.dart';
import 'our_game_posts_api.dart';
import 'our_games_api.dart';

final ourGamesApiProvider = Provider<OurGamesApi>((ref) {
  return OurGamesApi(ref.watch(apiClientProvider));
});

final ourGamesListProvider = FutureProvider<List<OurGameListItem>>((ref) {
  return ref.watch(ourGamesApiProvider).fetchOurGames();
});

final ourGameDetailProvider = FutureProvider.family<OurGameDetail, String>((
  ref,
  slug,
) {
  return ref.watch(ourGamesApiProvider).fetchOurGameDetail(slug);
});

final ourGamePostsApiProvider = Provider<OurGamePostsApi>((ref) {
  return OurGamePostsApi(ref.watch(apiClientProvider));
});

/// Первая страница новостей по игре (id из `OurGameDetail.id`).
final ourGamePostsProvider = FutureProvider.family<OurGamePostPage, int>((
  ref,
  gameId,
) {
  return ref.watch(ourGamePostsApiProvider).fetchPosts(gameId: gameId);
});

/// Полная новость (с `fullDescription`) — для модалки с подробностями.
final ourGamePostDetailProvider = FutureProvider.family<OurGamePostDetail, int>(
  (ref, postId) {
    return ref.watch(ourGamePostsApiProvider).fetchPost(postId);
  },
);
