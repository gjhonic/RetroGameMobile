import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/presentation/account_menu_sheet.dart';
import '../../profile/data/profile_repository.dart';
import '../data/shell_search_provider.dart';

/// Подсказки верхнего поиска по вкладке нижнего меню (индекс — как в
/// [MainShellScreen._tabIcons]).
const _searchHints = [
  'Поиск игр',
  'Поиск новостей',
  'Поиск в уведомлениях',
  'Поиск в меню',
];

/// Общий каркас приложения: нижняя навигация (Главная/Новости/Уведомления/
/// Меню) + верхняя панель (поиск, привязанный к текущей вкладке, и
/// аватар/иконка входа), одинаковые на всех вкладках.
class MainShellScreen extends ConsumerWidget {
  const MainShellScreen({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const _tabIcons = [
    Icons.home_rounded,
    Icons.article_rounded,
    Icons.notifications_rounded,
    Icons.menu_rounded,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabIndex = navigationShell.currentIndex;
    final isLoggedIn = ref.watch(isLoggedInProvider);

    return Scaffold(
      appBar: AppBar(
        title: _SearchField(
          key: ValueKey(tabIndex),
          hintText: _searchHints[tabIndex],
          initialValue: ref.read(tabSearchQueryProvider(tabIndex)),
          onChanged: (value) => ref
              .read(tabSearchQueryProvider(tabIndex).notifier)
              .setQuery(value),
        ),
        actions: [
          IconButton(
            tooltip: isLoggedIn ? 'Профиль' : 'Вход',
            icon: isLoggedIn
                ? const _AccountAvatar()
                : const Icon(Icons.login_rounded),
            onPressed: () => isLoggedIn
                ? showAccountMenuSheet(context)
                : context.push('/login'),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: navigationShell,
      bottomNavigationBar: _SquareBottomNavBar(
        icons: _tabIcons,
        selectedIndex: tabIndex,
        onSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}

/// Аватар текущего пользователя в верхней панели (GET /api/cabinet/profile);
/// пока не загрузился или аватар не задан — иконка-заглушка.
class _AccountAvatar extends ConsumerWidget {
  const _AccountAvatar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final avatarUrl = AppConfig.resolveMediaUrl(
      ref.watch(profileProvider).value?.avatarUrl,
    );
    if (avatarUrl == null) {
      return const Icon(Icons.account_circle_rounded, size: 34);
    }
    return CircleAvatar(
      radius: 18,
      backgroundImage: CachedNetworkImageProvider(avatarUrl),
    );
  }
}

/// Нижняя навигация без подписей: крупные иконки, выбранная вкладка —
/// сплошной квадратный блок на всю высоту панели.
class _SquareBottomNavBar extends StatelessWidget {
  const _SquareBottomNavBar({
    required this.icons,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<IconData> icons;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: SizedBox(
        height: 72,
        child: Row(
          children: [
            for (var index = 0; index < icons.length; index++)
              Expanded(
                child: _SquareNavItem(
                  icon: icons[index],
                  selected: index == selectedIndex,
                  indicatorColor: colorScheme.primary,
                  selectedIconColor: colorScheme.primary,
                  iconColor: colorScheme.onSurfaceVariant,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SquareNavItem extends StatelessWidget {
  const _SquareNavItem({
    required this.icon,
    required this.selected,
    required this.indicatorColor,
    required this.selectedIconColor,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final Color indicatorColor;
  final Color selectedIconColor;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 3,
            color: selected ? indicatorColor : Colors.transparent,
          ),
          Expanded(
            child: Center(
              child: Icon(
                icon,
                size: 30,
                color: selected ? selectedIconColor : iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({
    required this.hintText,
    required this.initialValue,
    required this.onChanged,
    super.key,
  });

  final String hintText;
  final String initialValue;
  final ValueChanged<String> onChanged;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late final _controller = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: const Icon(Icons.search),
        isDense: true,
      ),
      onSubmitted: widget.onChanged,
    );
  }
}
