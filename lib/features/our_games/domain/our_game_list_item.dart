import 'package:freezed_annotation/freezed_annotation.dart';

part 'our_game_list_item.freezed.dart';
part 'our_game_list_item.g.dart';

/// Элемент списка — соответствует `items[]` из GET /api/our-games.
@freezed
abstract class OurGameListItem with _$OurGameListItem {
  const factory OurGameListItem({
    required int id,
    required String name,
    required String slug,
    String? status,
    String? coverImageUrl,
    String? currentVersion,
    String? releaseDate,
    @Default([]) List<String> genres,
  }) = _OurGameListItem;

  factory OurGameListItem.fromJson(Map<String, dynamic> json) =>
      _$OurGameListItemFromJson(json);
}
