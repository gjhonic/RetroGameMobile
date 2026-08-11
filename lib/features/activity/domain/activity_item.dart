import 'package:freezed_annotation/freezed_annotation.dart';

import '../../takes/domain/take.dart';

part 'activity_item.freezed.dart';

/// Единица ленты активности. Сейчас только «написал тэйк», позже добавятся
/// другие виды (подписки на пользователей, реакции, комментарии и т.п.) —
/// каждый новый вид добавляется отдельным вариантом фабрики; `sealed`
/// заставляет компилятор напомнить обо всех местах (`ActivityItemX`,
/// `_ActivityCard` в `activity_screen.dart`), которые нужно дополнить.
@freezed
sealed class ActivityItem with _$ActivityItem {
  const factory ActivityItem.take(Take take) = TakeActivity;
}

/// Общие поля, по которым лента сортируется/фильтруется независимо от типа.
extension ActivityItemX on ActivityItem {
  DateTime get createdAt => switch (this) {
    TakeActivity(:final take) => DateTime.parse(take.createdAt),
  };
}
