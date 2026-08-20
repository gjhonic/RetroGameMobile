import 'package:freezed_annotation/freezed_annotation.dart';

part 'take_author.freezed.dart';
part 'take_author.g.dart';

/// Автор тэйка/комментария — вложенный объект в ответах `/api/takes...`.
/// `nickname` бэкенд иногда отдаёт `null` (например, у пользователей без
/// заполненного никнейма) — на UI подставляется значение по умолчанию, см.
/// [displayName].
@freezed
abstract class TakeAuthor with _$TakeAuthor {
  const factory TakeAuthor({int? id, String? nickname}) = _TakeAuthor;

  factory TakeAuthor.fromJson(Map<String, dynamic> json) =>
      _$TakeAuthorFromJson(json);
}

extension TakeAuthorX on TakeAuthor {
  String get displayName =>
      (nickname != null && nickname!.isNotEmpty) ? nickname! : 'Пользователь';
}
