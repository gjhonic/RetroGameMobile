import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_detail.dart';

void main() {
  group('OurGameDetail.fromJson', () {
    test('parses a full response', () {
      final detail = OurGameDetail.fromJson({
        'id': 1,
        'name': 'Retro Quest',
        'slug': 'retro-quest',
        'status': 'released',
        'coverImageUrl': '/uploads/covers/1.jpg',
        'bannerImageUrl': '/uploads/banners/1.jpg',
        'currentVersion': '1.0.0',
        'releaseDate': '2026-01-01',
        'description': '<p>Описание игры</p>',
        'genres': ['RPG'],
        'screenshotUrls': [
          'https://cdn.example.com/1.jpg',
          'https://cdn.example.com/2.jpg',
        ],
      });

      expect(detail.id, 1);
      expect(detail.name, 'Retro Quest');
      expect(detail.bannerImageUrl, '/uploads/banners/1.jpg');
      expect(detail.description, '<p>Описание игры</p>');
      expect(detail.screenshotUrls, hasLength(2));
    });

    test('defaults optional and list fields when missing', () {
      final detail = OurGameDetail.fromJson({
        'id': 2,
        'name': 'Another Game',
        'slug': 'another-game',
      });

      expect(detail.status, isNull);
      expect(detail.coverImageUrl, isNull);
      expect(detail.bannerImageUrl, isNull);
      expect(detail.description, isNull);
      expect(detail.genres, isEmpty);
      expect(detail.screenshotUrls, isEmpty);
    });
  });
}
