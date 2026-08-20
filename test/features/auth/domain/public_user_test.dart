import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/features/auth/domain/public_user.dart';

void main() {
  group('PublicUser.fromJson', () {
    test('allows a missing nickname', () {
      final user = PublicUser.fromJson({
        'email': 'user@example.com',
        'role': 'ROLE_USER',
        'createdAt': '2026-01-01T00:00:00Z',
      });

      expect(user.nickname, isNull);
    });
  });

  group('PublicUserX.displayName', () {
    test('returns the nickname when it is set', () {
      const user = PublicUser(
        email: 'user@example.com',
        nickname: 'Vlad',
        role: 'ROLE_USER',
        createdAt: '2026-01-01T00:00:00Z',
      );

      expect(user.displayName, 'Vlad');
    });

    test('falls back to a default label when the nickname is null', () {
      const user = PublicUser(
        email: 'user@example.com',
        role: 'ROLE_USER',
        createdAt: '2026-01-01T00:00:00Z',
      );

      expect(user.displayName, 'Пользователь');
    });

    test('falls back to a default label when the nickname is empty', () {
      const user = PublicUser(
        email: 'user@example.com',
        nickname: '',
        role: 'ROLE_USER',
        createdAt: '2026-01-01T00:00:00Z',
      );

      expect(user.displayName, 'Пользователь');
    });
  });
}
