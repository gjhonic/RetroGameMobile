import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_list_item.dart';

part 'game_page.freezed.dart';
part 'game_page.g.dart';

/// Постраничный ответ GET /api/games.
@freezed
abstract class GamePage with _$GamePage {
  const factory GamePage({
    required List<GameListItem> items,
    required int total,
    required int page,
    required int totalPages,
  }) = _GamePage;

  factory GamePage.fromJson(Map<String, dynamic> json) =>
      _$GamePageFromJson(json);
}
