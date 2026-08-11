import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../takes/presentation/takes_section.dart';
import '../data/games_repository.dart';
import '../domain/game_detail.dart';

/// Карточка игры: обложка, скриншоты, описание и метаданные из GET /api/games/{slug}.
class GameDetailScreen extends ConsumerWidget {
  const GameDetailScreen({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(gameDetailProvider(slug));

    return Scaffold(
      appBar: AppBar(title: Text(detail.value?.name ?? 'Игра')),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ErrorView(
          message: error.toString(),
          onRetry: () => ref.invalidate(gameDetailProvider(slug)),
        ),
        data: (game) => _GameDetailBody(game: game),
      ),
    );
  }
}

class _GameDetailBody extends StatelessWidget {
  const _GameDetailBody({required this.game});

  final GameDetail game;

  @override
  Widget build(BuildContext context) {
    final coverUrl = AppConfig.resolveMediaUrl(game.coverImageUrl);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (coverUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: CachedNetworkImage(imageUrl: coverUrl, fit: BoxFit.cover),
            ),
          ),
        const SizedBox(height: 16),
        Text(game.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (game.releaseDate != null)
              _InfoChip(icon: Icons.event, label: game.releaseDate!),
            if (game.metacriticScore != null)
              _InfoChip(
                icon: Icons.star,
                label: 'Metacritic ${game.metacriticScore}',
              ),
            if (game.rating != null)
              _InfoChip(
                icon: Icons.thumb_up,
                label: 'Рейтинг ${game.rating!.toStringAsFixed(1)}',
              ),
            if (game.popularity != null)
              _InfoChip(
                icon: Icons.trending_up,
                label: '${game.popularity} обзоров',
              ),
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
              itemBuilder: (context, index) => GestureDetector(
                onTap: () =>
                    _openScreenshot(context, game.screenshotUrls, index),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: game.screenshotUrls[index],
                    width: 220,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 20),
        _NamedEntitySection(title: 'Жанры', values: game.genres),
        _NamedEntitySection(title: 'Платформы', values: game.platforms),
        _NamedEntitySection(title: 'Разработчики', values: game.developers),
        _NamedEntitySection(title: 'Издатели', values: game.publishers),
        if (game.id != null) ...[
          const SizedBox(height: 20),
          TakesSection(gameId: game.id!),
        ],
      ],
    );
  }

  void _openScreenshot(
    BuildContext context,
    List<String> urls,
    int initialIndex,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
            _ScreenshotViewer(urls: urls, initialIndex: initialIndex),
      ),
    );
  }
}

class _ScreenshotViewer extends StatelessWidget {
  const _ScreenshotViewer({required this.urls, required this.initialIndex});

  final List<String> urls;
  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: PageView.builder(
        controller: PageController(initialPage: initialIndex),
        itemCount: urls.length,
        itemBuilder: (context, index) => Center(
          child: InteractiveViewer(
            child: CachedNetworkImage(
              imageUrl: urls[index],
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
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

class _NamedEntitySection extends StatelessWidget {
  const _NamedEntitySection({required this.title, required this.values});

  final String title;
  final List<String> values;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(values.join(', ')),
        ],
      ),
    );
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
