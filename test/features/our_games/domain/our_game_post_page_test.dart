import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_post_page.dart';

void main() {
  group('OurGamePostPage.fromJson', () {
    test('parses items together with pagination fields', () {
      final page = OurGamePostPage.fromJson({
        'items': [
          {
            'id': 1,
            'title': 'Новость 1',
            'shortDescription': '<p>Текст</p>',
            'postedAt': '2026-08-01T12:00:00Z',
          },
        ],
        'total': 5,
        'page': 1,
        'totalPages': 3,
      });

      expect(page.items, hasLength(1));
      expect(page.items.single.title, 'Новость 1');
      expect(page.total, 5);
      expect(page.page, 1);
      expect(page.totalPages, 3);
    });

    test('parses an empty items list', () {
      final page = OurGamePostPage.fromJson({
        'items': [],
        'total': 0,
        'page': 1,
        'totalPages': 0,
      });

      expect(page.items, isEmpty);
    });
  });
}
