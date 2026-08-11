import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/widgets/placeholder_tab_body.dart';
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
      appBar: AppBar(title: const Text('Активность')),
      body: feed.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(error.toString(), textAlign: TextAlign.center),
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const PlaceholderTabBody(
              icon: Icons.timeline_rounded,
              message: 'За последнюю неделю активности нет',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) =>
                _ActivityCard(item: items[index], myAvatarUrl: myAvatarUrl),
          );
        },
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
