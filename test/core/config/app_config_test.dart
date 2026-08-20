import 'package:flutter_test/flutter_test.dart';
import 'package:retrogame_mobile/core/config/app_config.dart';

void main() {
  group('AppConfig.resolveMediaUrl', () {
    test('returns null for a missing URL', () {
      expect(AppConfig.resolveMediaUrl(null), isNull);
      expect(AppConfig.resolveMediaUrl(''), isNull);
    });

    test('keeps an absolute URL unchanged', () {
      const url = 'https://cdn.example.com/game.jpg';

      expect(AppConfig.resolveMediaUrl(url), url);
    });

    test('adds the API base URL to a relative path', () {
      const path = '/uploads/games/game.jpg';

      expect(AppConfig.resolveMediaUrl(path), '${AppConfig.apiBaseUrl}$path');
    });

    test('adds a leading slash to a relative path missing one', () {
      const path = 'uploads/avatars/2.jpg';

      expect(AppConfig.resolveMediaUrl(path), '${AppConfig.apiBaseUrl}/$path');
    });
  });
}
