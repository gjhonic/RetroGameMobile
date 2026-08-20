import 'package:freezed_annotation/freezed_annotation.dart';

import 'our_game_post.dart';

part 'our_game_post_page.freezed.dart';
part 'our_game_post_page.g.dart';

/// Постраничный ответ GET /api/our-game-posts.
@freezed
abstract class OurGamePostPage with _$OurGamePostPage {
  const factory OurGamePostPage({
    required List<OurGamePost> items,
    required int total,
    required int page,
    required int totalPages,
  }) = _OurGamePostPage;

  factory OurGamePostPage.fromJson(Map<String, dynamic> json) =>
      _$OurGamePostPageFromJson(json);
}
