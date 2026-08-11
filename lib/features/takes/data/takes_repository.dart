import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../domain/take.dart';
import 'takes_api.dart';

final takesApiProvider = Provider<TakesApi>((ref) {
  return TakesApi(ref.watch(apiClientProvider));
});

/// Тэйки конкретной игры, отсортированные по популярности (лайки минус
/// дизлайки — бэкенд отдаёт только сортировку по дате, см. `TakesApi`).
final gameTakesProvider = FutureProvider.family<List<Take>, int>((
  ref,
  gameId,
) async {
  final takes = await ref.watch(takesApiProvider).fetchTakesForGame(gameId);
  return [...takes]..sort(
    (a, b) =>
        (b.likeCount - b.dislikeCount).compareTo(a.likeCount - a.dislikeCount),
  );
});
