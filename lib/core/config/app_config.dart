import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// Адрес бэкенда RetroGame. Переопределяется через API_BASE_URL в .env
/// (дефолт, в репозитории) / .env.local (личный адрес, не коммитится) —
/// см. `make run`/`make build-apk` (--dart-define-from-file).
class AppConfig {
  const AppConfig._();

  static const String _override = String.fromEnvironment('API_BASE_URL');

  static String get apiBaseUrl {
    if (_override.isNotEmpty) {
      return _override;
    }
    // Android-эмулятор видит хост-машину по 10.0.2.2, а не localhost.
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:8000';
    }
    return 'http://localhost:8000';
  }

  /// coverImageUrl приходит с бэкенда относительным путём (например,
  /// "/uploads/covers/x.jpg"), а screenshotUrls — уже абсолютные ссылки Steam
  /// CDN. avatarUrl тоже относительный, но без ведущего слэша (например,
  /// "uploads/avatars/2.jpg") — нормализуем перед склейкой.
  static String? resolveMediaUrl(String? url) {
    if (url == null || url.isEmpty) {
      return null;
    }
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    }
    final path = url.startsWith('/') ? url : '/$url';
    return '$apiBaseUrl$path';
  }
}
