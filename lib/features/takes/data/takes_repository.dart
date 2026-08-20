import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../domain/take_page.dart';
import 'takes_api.dart';

final takesApiProvider = Provider<TakesApi>((ref) {
  return TakesApi(ref.watch(apiClientProvider));
});

/// Первая страница тэйков конкретной игры, отсортированная по популярности
/// (лайки минус дизлайки — бэкенд отдаёт только сортировку по дате, см.
/// `TakesApi`). `totalPages` — чтобы `TakesSection` знала, есть ли что ещё
/// подгружать сверх этой страницы.
final gameTakesProvider = FutureProvider.family<TakePage, int>((
  ref,
  gameId,
) async {
  final page = await ref.watch(takesApiProvider).fetchTakes(gameId: gameId);
  final sortedItems = [...page.items]
    ..sort(
      (a, b) => (b.likeCount - b.dislikeCount).compareTo(
        a.likeCount - a.dislikeCount,
      ),
    );
  return page.copyWith(items: sortedItems);
});
