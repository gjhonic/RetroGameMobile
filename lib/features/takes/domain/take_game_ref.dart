import 'package:freezed_annotation/freezed_annotation.dart';

part 'take_game_ref.freezed.dart';
part 'take_game_ref.g.dart';

/// Игра, к которой относится тэйк — вложенный объект в ответах `/api/takes...`.
@freezed
abstract class TakeGameRef with _$TakeGameRef {
  const factory TakeGameRef({
    int? id,
    required String name,
    required String slug,
  }) = _TakeGameRef;

  factory TakeGameRef.fromJson(Map<String, dynamic> json) =>
      _$TakeGameRefFromJson(json);
}
