import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/auth_repository.dart';

/// Меню аккаунта: открывается по тапу на иконку профиля в верхней панели,
/// когда пользователь вошёл (см. `MainShellScreen`).
Future<void> showAccountMenuSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => const _AccountMenuSheet(),
  );
}

class _AccountMenuSheet extends ConsumerWidget {
  const _AccountMenuSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final errorColor = Theme.of(context).colorScheme.error;

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.timeline_rounded),
            title: const Text('Активность'),
            onTap: () {
              Navigator.of(context).pop();
              context.push('/activity');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Настройки'),
            onTap: () {
              Navigator.of(context).pop();
              context.push('/profile-settings');
            },
          ),
          ListTile(
            leading: Icon(Icons.logout_rounded, color: errorColor),
            title: Text('Выход', style: TextStyle(color: errorColor)),
            onTap: () async {
              Navigator.of(context).pop();
              await ref.read(authControllerProvider.notifier).logout();
            },
          ),
        ],
      ),
    );
  }
}
