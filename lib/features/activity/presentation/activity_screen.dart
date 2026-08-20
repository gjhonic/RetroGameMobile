import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../profile/data/profile_repository.dart';
import '../data/activity_repository.dart';
import '../domain/activity_item.dart';
import 'take_activity_card.dart';

/// Лента активности текущего пользователя. Сейчас — тэйки за последнюю
/// неделю; структура (`ActivityItem` + карточка на каждый тип) готова под
/// другие виды активности (подписки на пользователей и т.п.), которые
/// появятся позже.
class ActivityScreen extends ConsumerWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(activityFeedProvider);
    final myAvatarUrl = AppConfig.resolveMediaUrl(
      ref.watch(profileProvider).value?.avatarUrl,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Активность'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => ref.invalidate(activityFeedProvider),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(activityFeedProvider.future),
        child: feed.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) =>
              _ScrollableMessage(message: error.toString()),
          data: (items) {
            if (items.isEmpty) {
              return const _ScrollableMessage(
                icon: Icons.timeline_rounded,
                message: 'За последнюю неделю активности нет',
              );
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _ActivityCard(item: items[index], myAvatarUrl: myAvatarUrl),
            );
          },
        ),
      ),
    );
  }
}

/// Сообщение (ошибка/пусто), но в прокручиваемом контейнере — чтобы
/// `RefreshIndicator` ловил жест pull-to-refresh, даже когда контент не
/// заполняет экран.
class _ScrollableMessage extends StatelessWidget {
  const _ScrollableMessage({
    this.icon = Icons.error_outline,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: constraints.maxHeight,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 48, color: colorScheme.onSurfaceVariant),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Диспетчер карточки по типу активности — единственное место, которое
/// нужно дополнить при добавлении нового варианта `ActivityItem`.
class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.item, required this.myAvatarUrl});

  final ActivityItem item;
  final String? myAvatarUrl;

  @override
  Widget build(BuildContext context) {
    return switch (item) {
      TakeActivity(:final take) => TakeActivityCard(
        take: take,
        authorAvatarUrl: myAvatarUrl,
      ),
    };
  }
}
