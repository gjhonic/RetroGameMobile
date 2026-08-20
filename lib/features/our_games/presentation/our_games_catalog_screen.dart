import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../data/our_games_repository.dart';
import '../domain/our_game_list_item.dart';

/// Экран «Наши игры»: плоский список из GET /api/our-games (без пагинации,
/// в отличие от каталога `GameCatalogScreen`).
class OurGamesCatalogScreen extends ConsumerWidget {
  const OurGamesCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ourGames = ref.watch(ourGamesListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Наши игры')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(ourGamesListProvider.future),
        child: ourGames.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) =>
              _ScrollableMessage(message: error.toString()),
          data: (items) {
            if (items.isEmpty) {
              return const _ScrollableMessage(message: 'Пока нет своих игр');
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
                var crossAxisCount = 1;
                if (isTablet) {
                  crossAxisCount = constraints.maxWidth >= 1200 ? 3 : 2;
                }

                return GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 16 / 9,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      _OurGamePosterCard(game: items[index]),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _OurGamePosterCard extends StatelessWidget {
  const _OurGamePosterCard({required this.game});

  final OurGameListItem game;

  @override
  Widget build(BuildContext context) {
    final coverUrl = AppConfig.resolveMediaUrl(game.coverImageUrl);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => context.push('/our-games/${game.slug}'),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (coverUrl != null)
              ColoredBox(
                color: Colors.black,
                child: CachedNetworkImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.contain,
                  errorWidget: (_, _, _) =>
                      _PosterPlaceholder(colorScheme: colorScheme),
                ),
              )
            else
              _PosterPlaceholder(colorScheme: colorScheme),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(10, 24, 10, 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0),
                      Colors.black.withValues(alpha: 0.85),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      game.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        height: 1.15,
                      ),
                    ),
                    if (game.currentVersion != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'v${game.currentVersion}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PosterPlaceholder extends StatelessWidget {
  const _PosterPlaceholder({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.videogame_asset_outlined,
        size: 40,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// Сообщение (ошибка/пусто) в прокручиваемом контейнере — чтобы
/// `RefreshIndicator` ловил жест pull-to-refresh, даже когда контент не
/// заполняет экран.
class _ScrollableMessage extends StatelessWidget {
  const _ScrollableMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: constraints.maxHeight,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(message, textAlign: TextAlign.center),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
