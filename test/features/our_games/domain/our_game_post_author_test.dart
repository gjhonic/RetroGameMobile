import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/our_games/domain/our_game_post_author.dart';

void main() {
  group('OurGamePostAuthor.fromJson', () {
    test('parses id and nickname', () {
      final author = OurGamePostAuthor.fromJson({'id': 5, 'nickname': 'Vlad'});

      expect(author.id, 5);
      expect(author.nickname, 'Vlad');
    });

    test('allows a missing nickname', () {
      final author = OurGamePostAuthor.fromJson({'id': 5});

      expect(author.nickname, isNull);
    });
  });
}
