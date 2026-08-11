import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Текст поиска в верхней панели, отдельный для каждой вкладки нижнего меню
/// (индекс вкладки — см. `MainShellScreen`).
class TabSearchQueryNotifier extends Notifier<String> {
  TabSearchQueryNotifier(this.tabIndex);

  final int tabIndex;

  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

final tabSearchQueryProvider =
    NotifierProvider.family<TabSearchQueryNotifier, String, int>(
      TabSearchQueryNotifier.new,
    );
