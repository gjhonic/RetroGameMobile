import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/placeholder_tab_body.dart';

/// Вкладка «Меню» — остальной раздел появится позже, «Настройки» всегда
/// внизу списка.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Expanded(
          child: PlaceholderTabBody(
            icon: Icons.menu_rounded,
            message: 'Остальные пункты меню появятся позже',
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
