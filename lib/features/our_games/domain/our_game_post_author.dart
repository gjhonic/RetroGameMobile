import 'package:freezed_annotation/freezed_annotation.dart';

part 'our_game_post_author.freezed.dart';
part 'our_game_post_author.g.dart';

/// Автор новости — вложенный объект в ответах `/api/our-game-posts...`.
@freezed
abstract class OurGamePostAuthor with _$OurGamePostAuthor {
  const factory OurGamePostAuthor({int? id, String? nickname}) =
      _OurGamePostAuthor;

  factory OurGamePostAuthor.fromJson(Map<String, dynamic> json) =>
      _$OurGamePostAuthorFromJson(json);
}
