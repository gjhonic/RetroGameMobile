import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_post_detail.dart';

void main() {
  group('OurGamePostDetail.fromJson', () {
    test('parses fullDescription in addition to the list fields', () {
      final detail = OurGamePostDetail.fromJson({
        'id': 10,
        'title': 'Вышло обновление 0.3.0',
        'shortDescription': '<p>Что нового</p>',
        'fullDescription': '<p>Полный текст новости</p>',
        'type': 'update',
        'imageUrl': 'uploads/posts/10.jpg',
        'postedAt': '2026-08-01T12:00:00Z',
        'author': {'id': 1, 'nickname': 'Vlad'},
      });

      expect(detail.fullDescription, '<p>Полный текст новости</p>');
      expect(detail.author?.id, 1);
    });
  });
}
