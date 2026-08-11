import 'package:freezed_annotation/freezed_annotation.dart';

import 'take_author.dart';
import 'take_game_ref.dart';

part 'take.freezed.dart';
part 'take.g.dart';

/// Тэйк об игре — элемент `items[]` из GET /api/takes и ответ
/// POST /api/cabinet/takes.
@freezed
abstract class Take with _$Take {
  const factory Take({
    required int id,
    required String text,
    required String createdAt,
    required TakeAuthor author,
    required TakeGameRef game,
    required int likeCount,
    required int dislikeCount,
    required int commentCount,
  }) = _Take;

  factory Take.fromJson(Map<String, dynamic> json) => _$TakeFromJson(json);
}
