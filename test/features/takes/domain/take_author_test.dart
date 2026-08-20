import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/takes/domain/take_author.dart';

void main() {
  group('TakeAuthor.fromJson', () {
    test('allows a missing nickname', () {
      final author = TakeAuthor.fromJson({'id': 1});

      expect(author.id, 1);
      expect(author.nickname, isNull);
    });
  });

  group('TakeAuthorX.displayName', () {
    test('returns the nickname when it is set', () {
      const author = TakeAuthor(id: 1, nickname: 'Vlad');

      expect(author.displayName, 'Vlad');
    });

    test('falls back to a default label when the nickname is null', () {
      const author = TakeAuthor(id: 1);

      expect(author.displayName, 'Пользователь');
    });

    test('falls back to a default label when the nickname is empty', () {
      const author = TakeAuthor(id: 1, nickname: '');

      expect(author.displayName, 'Пользователь');
    });
  });
}
