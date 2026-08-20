import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../shell/data/shell_search_provider.dart';
import '../data/games_repository.dart';
import '../domain/game_list_item.dart';
import '../domain/game_query.dart';

/// Индекс вкладки «Главная» в нижней навигации — см. `MainShellScreen`.
const _homeTabIndex = 0;

/// Содержимое вкладки «Главная»: постраничный список игр из GET /api/games,
/// поиск по названию берётся из общей верхней панели (`tabSearchQueryProvider`).
class GameCatalogScreen extends ConsumerStatefulWidget {
  const GameCatalogScreen({super.key});

  @override
  ConsumerState<GameCatalogScreen> createState() => _GameCatalogScreenState();
}

class _GameCatalogScreenState extends ConsumerState<GameCatalogScreen> {
  int _page = 1;

  void _goToPage(int page) {
    setState(() => _page = page);
  }

  @override
  Widget build(BuildContext context) {
    final searchName = ref.watch(tabSearchQueryProvider(_homeTabIndex));
    final query = GameQuery(page: _page, name: searchName);
    final gamesPage = ref.watch(gamesPageProvider(query));

    return RefreshIndicator(
      onRefresh: () => ref.refresh(gamesPageProvider(query).future),
      child: gamesPage.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            _ScrollableMessage(message: error.toString()),
        data: (page) {
          if (page.items.isEmpty) {
            return const _ScrollableMessage(message: 'Ничего не найдено');
          }
          return Column(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isTablet =
                        MediaQuery.sizeOf(context).shortestSide >= 600;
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
                      itemCount: page.items.length,
                      itemBuilder: (context, index) =>
                          _GamePosterCard(game: page.items[index]),
                    );
                  },
                ),
              ),
              if (page.totalPages > 1)
                _PaginationBar(
                  page: page.page,
                  totalPages: page.totalPages,
                  onPageChanged: _goToPage,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _GamePosterCard extends StatelessWidget {
  const _GamePosterCard({required this.game});

  final GameListItem game;

  @override
  Widget build(BuildContext context) {
    final coverUrl = AppConfig.resolveMediaUrl(game.coverImageUrl);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => context.push('/games/${game.slug}'),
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
                    if (game.releaseYear != null ||
                        game.metacriticScore != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (game.releaseYear != null)
                            Text(
                              game.releaseYear!,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.75),
                                fontSize: 12,
                              ),
                            ),
                          if (game.releaseYear != null &&
                              game.metacriticScore != null)
                            Text(
                              ' · ',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.75),
                                fontSize: 12,
                              ),
                            ),
                          if (game.metacriticScore != null) ...[
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                              size: 14,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${game.metacriticScore}',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.75),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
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

class _PaginationBar extends StatelessWidget {
  const _PaginationBar({
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
  });

  final int page;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: page > 1 ? () => onPageChanged(page - 1) : null,
            ),
            Text('$page / $totalPages'),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: page < totalPages
                  ? () => onPageChanged(page + 1)
                  : null,
            ),
          ],
        ),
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
