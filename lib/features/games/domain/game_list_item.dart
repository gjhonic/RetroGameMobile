import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_list_item.freezed.dart';
part 'game_list_item.g.dart';

/// Элемент списка каталога — соответствует `items[]` из GET /api/games.
@freezed
abstract class GameListItem with _$GameListItem {
  const factory GameListItem({
    int? id,
    required String name,
    required String slug,
    String? coverImageUrl,
    String? description,
    int? metacriticScore,
    int? popularity,
    String? releaseYear,
  }) = _GameListItem;

  factory GameListItem.fromJson(Map<String, dynamic> json) =>
      _$GameListItemFromJson(json);
}
