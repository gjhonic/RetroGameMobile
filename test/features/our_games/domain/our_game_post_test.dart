import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_post.dart';

void main() {
  group('OurGamePost.fromJson', () {
    test('parses a post with an author', () {
      final post = OurGamePost.fromJson({
        'id': 10,
        'title': 'Вышло обновление 0.3.0',
        'shortDescription': '<p>Что нового</p>',
        'type': 'update',
        'imageUrl': 'uploads/posts/10.jpg',
        'postedAt': '2026-08-01T12:00:00Z',
        'author': {'id': 1, 'nickname': 'Vlad'},
      });

      expect(post.id, 10);
      expect(post.title, 'Вышло обновление 0.3.0');
      expect(post.imageUrl, 'uploads/posts/10.jpg');
      expect(post.author?.nickname, 'Vlad');
    });

    test('allows missing type, imageUrl and author', () {
      final post = OurGamePost.fromJson({
        'id': 11,
        'title': 'Новость',
        'shortDescription': '<p>Текст</p>',
        'postedAt': '2026-08-02T12:00:00Z',
      });

      expect(post.type, isNull);
      expect(post.imageUrl, isNull);
      expect(post.author, isNull);
    });
  });
}
