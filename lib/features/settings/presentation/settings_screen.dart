import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_mode_provider.dart';

/// Настройки приложения — пока только выбор темы.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: RadioGroup<ThemeMode>(
        groupValue: themeMode,
        onChanged: (mode) {
          if (mode != null) {
            ref.read(themeModeProvider.notifier).setMode(mode);
          }
        },
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text('Тема'),
            ),
            for (final option in _themeOptions)
              RadioListTile<ThemeMode>(
                value: option.mode,
                title: Text(option.label),
                secondary: Icon(option.icon),
              ),
          ],
        ),
      ),
    );
  }
}

class _ThemeOption {
  const _ThemeOption(this.mode, this.label, this.icon);

  final ThemeMode mode;
  final String label;
  final IconData icon;
}

const _themeOptions = [
  _ThemeOption(ThemeMode.system, 'Системная', Icons.brightness_auto_rounded),
  _ThemeOption(ThemeMode.light, 'Светлая', Icons.light_mode_rounded),
  _ThemeOption(ThemeMode.dark, 'Тёмная', Icons.dark_mode_rounded),
];
