import 'package:freezed_annotation/freezed_annotation.dart';

import 'our_game_post_author.dart';

part 'our_game_post_detail.freezed.dart';
part 'our_game_post_detail.g.dart';

/// Полная новость — ответ GET /api/our-game-posts/{id}. В отличие от
/// `OurGamePost` (элемент списка) содержит `fullDescription` — HTML,
/// который не приходит в `/api/our-game-posts`.
@freezed
abstract class OurGamePostDetail with _$OurGamePostDetail {
  const factory OurGamePostDetail({
    required int id,
    required String title,
    required String shortDescription,
    required String fullDescription,
    String? type,
    String? imageUrl,
    required String postedAt,
    OurGamePostAuthor? author,
  }) = _OurGamePostDetail;

  factory OurGamePostDetail.fromJson(Map<String, dynamic> json) =>
      _$OurGamePostDetailFromJson(json);
}
