import 'package:freezed_annotation/freezed_annotation.dart';

import 'take.dart';

part 'take_page.freezed.dart';
part 'take_page.g.dart';

/// Постраничный ответ GET /api/takes.
@freezed
abstract class TakePage with _$TakePage {
  const factory TakePage({
    required List<Take> items,
    required int total,
    required int page,
    required int totalPages,
  }) = _TakePage;

  factory TakePage.fromJson(Map<String, dynamic> json) =>
      _$TakePageFromJson(json);
}
