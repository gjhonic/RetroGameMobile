import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../data/our_games_repository.dart';
import '../domain/our_game_detail.dart';
import 'our_game_posts_section.dart';

/// Карточка своей игры: обложка, описание и новости по игре из
/// GET /api/our-games/{slug} + GET /api/our-game-posts.
class OurGameDetailScreen extends ConsumerWidget {
  const OurGameDetailScreen({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(ourGameDetailProvider(slug));

    return Scaffold(
      appBar: AppBar(title: Text(detail.value?.name ?? 'Наша игра')),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ErrorView(
          message: error.toString(),
          onRetry: () => ref.invalidate(ourGameDetailProvider(slug)),
        ),
        data: (game) => _OurGameDetailBody(game: game),
      ),
    );
  }
}

class _OurGameDetailBody extends StatelessWidget {
  const _OurGameDetailBody({required this.game});

  final OurGameDetail game;

  /// Соотношение сторон баннера своей игры на бэкенде — 1100×370, шире
  /// стандартных 16:9 (обложек), поэтому обрезать `BoxFit.cover` его нельзя —
  /// показываем целиком через `BoxFit.contain`.
  static const _bannerAspectRatio = 1100 / 370;

  @override
  Widget build(BuildContext context) {
    final bannerUrl = AppConfig.resolveMediaUrl(game.bannerImageUrl);
    final coverUrl = AppConfig.resolveMediaUrl(game.coverImageUrl);
    final headerUrl = bannerUrl ?? coverUrl;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (headerUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: bannerUrl != null ? _bannerAspectRatio : 16 / 9,
              child: ColoredBox(
                color: Colors.black,
                child: CachedNetworkImage(
                  imageUrl: headerUrl,
                  fit: bannerUrl != null ? BoxFit.contain : BoxFit.cover,
                ),
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text(game.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (game.currentVersion != null)
              _InfoChip(
                icon: Icons.new_releases_outlined,
                label: 'v${game.currentVersion}',
              ),
            if (game.releaseDate != null)
              _InfoChip(icon: Icons.event, label: game.releaseDate!),
          ],
        ),
        if (game.description != null && game.description!.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            game.description!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
        if (game.screenshotUrls.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text('Скриншоты', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 140,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: game.screenshotUrls.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: AppConfig.resolveMediaUrl(
                    game.screenshotUrls[index],
                  )!,
                  width: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
        if (game.genres.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text('Жанры', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(game.genres.join(', ')),
        ],
        const SizedBox(height: 20),
        OurGamePostsSection(gameId: game.id),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Повторить')),
          ],
        ),
      ),
    );
  }
}
