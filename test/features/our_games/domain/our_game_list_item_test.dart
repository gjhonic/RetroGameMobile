import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_list_item.dart';

void main() {
  group('OurGameListItem.fromJson', () {
    test('parses a full response item', () {
      final item = OurGameListItem.fromJson({
        'id': 1,
        'name': 'Retro Quest',
        'slug': 'retro-quest',
        'status': 'in_development',
        'coverImageUrl': '/uploads/covers/1.jpg',
        'currentVersion': '0.3.0',
        'releaseDate': '2026-12-01',
        'genres': ['RPG', 'Platformer'],
      });

      expect(item.id, 1);
      expect(item.name, 'Retro Quest');
      expect(item.slug, 'retro-quest');
      expect(item.status, 'in_development');
      expect(item.coverImageUrl, '/uploads/covers/1.jpg');
      expect(item.currentVersion, '0.3.0');
      expect(item.releaseDate, '2026-12-01');
      expect(item.genres, ['RPG', 'Platformer']);
    });

    test('defaults optional fields when missing', () {
      final item = OurGameListItem.fromJson({
        'id': 2,
        'name': 'Another Game',
        'slug': 'another-game',
      });

      expect(item.status, isNull);
      expect(item.coverImageUrl, isNull);
      expect(item.currentVersion, isNull);
      expect(item.releaseDate, isNull);
      expect(item.genres, isEmpty);
    });
  });
}
