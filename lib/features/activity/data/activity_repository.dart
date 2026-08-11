import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../profile/data/profile_repository.dart';
import '../../takes/data/takes_repository.dart';
import '../../takes/domain/take.dart';
import '../domain/activity_item.dart';

/// Как далеко назад собираем активность — пока единственный тип ленты
/// («мои тэйки за неделю»), при появлении новых типов у каждого может быть
/// своё окно.
const _takesActivityWindow = Duration(days: 7);

/// Лента активности текущего пользователя. Сейчас — только тэйки за
/// последнюю неделю: отдельного эндпоинта «мои тэйки» бэкенд не даёт,
/// поэтому идём по общей ленте GET /api/takes (сортировка по дате) и
/// фильтруем на клиенте по автору, останавливаясь на первой странице, где
/// встретили запись старше окна — дальше по списку только более старые.
final activityFeedProvider = FutureProvider<List<ActivityItem>>((ref) async {
  final me = await ref.watch(profileProvider.future);
  final takesApi = ref.watch(takesApiProvider);

  final cutoff = DateTime.now().subtract(_takesActivityWindow);
  final myTakes = <Take>[];
  var page = 1;
  while (true) {
    final takePage = await takesApi.fetchTakes(page: page);
    var reachedCutoff = false;
    for (final take in takePage.items) {
      if (DateTime.parse(take.createdAt).isBefore(cutoff)) {
        reachedCutoff = true;
        break;
      }
      if (take.author.id == me.id) {
        myTakes.add(take);
      }
    }
    if (reachedCutoff || page >= takePage.totalPages) {
      break;
    }
    page++;
  }

  return [for (final take in myTakes) ActivityItem.take(take)];
});
