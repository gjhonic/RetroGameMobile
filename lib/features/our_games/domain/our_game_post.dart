import 'package:freezed_annotation/freezed_annotation.dart';

import 'our_game_post_author.dart';

part 'our_game_post.freezed.dart';
part 'our_game_post.g.dart';

/// Новость по своей игре — элемент `items[]` из GET /api/our-game-posts.
/// `shortDescription` приходит HTML-разметкой (`<p>`, `<strong>` и т.п.) —
/// вывод на UI см. `OurGamePostsSection`.
@freezed
abstract class OurGamePost with _$OurGamePost {
  const factory OurGamePost({
    required int id,
    required String title,
    required String shortDescription,
    String? type,
    String? imageUrl,
    required String postedAt,
    OurGamePostAuthor? author,
  }) = _OurGamePost;

  factory OurGamePost.fromJson(Map<String, dynamic> json) =>
      _$OurGamePostFromJson(json);
}
