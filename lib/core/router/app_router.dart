import 'package:go_router/go_router.dart';

import '../../features/activity/presentation/activity_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/games/presentation/game_catalog_screen.dart';
import '../../features/games/presentation/game_detail_screen.dart';
import '../../features/menu/presentation/menu_screen.dart';
import '../../features/news/presentation/news_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/our_games/presentation/our_game_detail_screen.dart';
import '../../features/our_games/presentation/our_games_catalog_screen.dart';
import '../../features/profile/presentation/profile_settings_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/shell/presentation/main_shell_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';

/// Нижняя навигация (Главная/Новости/Уведомления/Меню) — общий каркас
/// `MainShellScreen`, у каждой вкладки свой navigator (сохраняет стек при
/// переключении). Экраны вне каркаса (сплэш, детали игры, вход, регистрация,
/// настройки, активность) открываются поверх и скрывают нижнюю панель.
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShellScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              name: 'home',
              builder: (context, state) => const GameCatalogScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/news',
              name: 'news',
              builder: (context, state) => const NewsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/notifications',
              name: 'notifications',
              builder: (context, state) => const NotificationsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/menu',
              name: 'menu',
              builder: (context, state) => const MenuScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/games/:slug',
      name: 'game-detail',
      builder: (context, state) =>
          GameDetailScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/our-games',
      name: 'our-games',
      builder: (context, state) => const OurGamesCatalogScreen(),
    ),
    GoRoute(
      path: '/our-games/:slug',
      name: 'our-game-detail',
      builder: (context, state) =>
          OurGameDetailScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/activity',
      name: 'activity',
      builder: (context, state) => const ActivityScreen(),
    ),
    GoRoute(
      path: '/profile-settings',
      name: 'profile-settings',
      builder: (context, state) => const ProfileSettingsScreen(),
    ),
  ],
);
