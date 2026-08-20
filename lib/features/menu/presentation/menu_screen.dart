import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Вкладка «Меню»: Лента (активность), Наши игры, Игры — «Настройки»
/// всегда внизу списка.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.timeline_rounded),
                title: const Text('Лента'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/activity'),
              ),
              ListTile(
                leading: const Icon(Icons.videogame_asset_rounded),
                title: const Text('Наши игры'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/our-games'),
              ),
              ListTile(
                leading: const Icon(Icons.grid_view_rounded),
                title: const Text('Игры'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/'),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        SafeArea(
          top: false,
          child: ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Настройки'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings'),
          ),
        ),
      ],
    );
  }
}
