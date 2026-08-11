import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_detail.freezed.dart';
part 'game_detail.g.dart';

/// Карточка игры — соответствует ответу GET /api/games/{slug}.
@freezed
abstract class GameDetail with _$GameDetail {
  const factory GameDetail({
    int? id,
    required String name,
    required String slug,
    String? coverImageUrl,
    @Default([]) List<String> screenshotUrls,
    String? description,
    double? rating,
    int? metacriticScore,
    int? popularity,
    String? releaseDate,
    @Default([]) List<String> developers,
    @Default([]) List<String> publishers,
    @Default([]) List<String> genres,
    @Default([]) List<String> platforms,
  }) = _GameDetail;

  factory GameDetail.fromJson(Map<String, dynamic> json) =>
      _$GameDetailFromJson(json);
}
