import 'package:freezed_annotation/freezed_annotation.dart';

part 'take_author.freezed.dart';
part 'take_author.g.dart';

/// Автор тэйка/комментария — вложенный объект в ответах `/api/takes...`.
@freezed
abstract class TakeAuthor with _$TakeAuthor {
  const factory TakeAuthor({int? id, required String nickname}) = _TakeAuthor;

  factory TakeAuthor.fromJson(Map<String, dynamic> json) =>
      _$TakeAuthorFromJson(json);
}
