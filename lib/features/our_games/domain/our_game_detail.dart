import 'package:freezed_annotation/freezed_annotation.dart';

part 'our_game_detail.freezed.dart';
part 'our_game_detail.g.dart';

/// Карточка своей игры — соответствует ответу GET /api/our-games/{slug}.
@freezed
abstract class OurGameDetail with _$OurGameDetail {
  const factory OurGameDetail({
    required int id,
    required String name,
    required String slug,
    String? status,
    String? coverImageUrl,
    String? bannerImageUrl,
    String? currentVersion,
    String? releaseDate,
    String? description,
    @Default([]) List<String> genres,
    @Default([]) List<String> screenshotUrls,
  }) = _OurGameDetail;

  factory OurGameDetail.fromJson(Map<String, dynamic> json) =>
      _$OurGameDetailFromJson(json);
}
