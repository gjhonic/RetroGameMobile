import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../auth/data/auth_repository.dart';
import '../data/takes_repository.dart';
import '../domain/take.dart';
import '../domain/take_author.dart';

/// Самые популярные тэйки об игре + форма для публикации своего —
/// см. `TakesApi`. Встраивается в `GameDetailScreen`.
class TakesSection extends ConsumerStatefulWidget {
  const TakesSection({required this.gameId, super.key});

  final int gameId;

  @override
  ConsumerState<TakesSection> createState() => _TakesSectionState();
}

class _TakesSectionState extends ConsumerState<TakesSection> {
  static const _pageSize = 5;

  final _controller = TextEditingController();
  bool _isSubmitting = false;
  String? _errorMessage;

  // Пагинация показа: сначала раскрываем уже загруженную (топ-20,
  // отсортированную по популярности) первую страницу порциями по 5, а когда
  // она закончится — догружаем следующие страницы бэкенда (сортировка там
  // уже только по дате).
  int _visibleCount = _pageSize;
  final List<Take> _moreTakes = [];
  int _nextPage = 2;
  bool _isLoadingMore = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref
          .read(takesApiProvider)
          .createTake(gameId: widget.gameId, text: text);
      _controller.clear();
      setState(() {
        _visibleCount = _pageSize;
        _moreTakes.clear();
        _nextPage = 2;
      });
      ref.invalidate(gameTakesProvider(widget.gameId));
    } on DioException catch (error) {
      setState(() => _errorMessage = _extractError(error));
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  String _extractError(DioException error) {
    final errors = (error.response?.data as Map?)?['errors'] as Map?;
    final textErrors = errors?['text'] as List?;
    if (textErrors != null && textErrors.isNotEmpty) {
      return textErrors.first as String;
    }
    return 'Не удалось опубликовать тэйк. Попробуйте ещё раз.';
  }

  Future<void> _loadMore(int firstPageCount, int totalPages) async {
    if (_visibleCount < firstPageCount) {
      setState(
        () => _visibleCount = (_visibleCount + _pageSize).clamp(
          0,
          firstPageCount,
        ),
      );
      return;
    }

    if (_isLoadingMore || _nextPage > totalPages) {
      return;
    }

    setState(() => _isLoadingMore = true);
    try {
      final nextPage = await ref
          .read(takesApiProvider)
          .fetchTakes(gameId: widget.gameId, page: _nextPage);
      setState(() {
        _moreTakes.addAll(nextPage.items);
        _nextPage++;
      });
    } finally {
      if (mounted) {
        setState(() => _isLoadingMore = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final takes = ref.watch(gameTakesProvider(widget.gameId));
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.forum_rounded, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text('Тэйки', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          takes.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stackTrace) =>
                const Text('Не удалось загрузить тэйки.'),
            data: (firstPage) {
              if (firstPage.items.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text('Пока нет тэйков — будь первым.'),
                );
              }

              final visibleFirstPage = firstPage.items.take(_visibleCount);
              final hasMore =
                  _visibleCount < firstPage.items.length ||
                  _nextPage <= firstPage.totalPages;

              return Column(
                children: [
                  for (final take in visibleFirstPage) _TakeCard(take: take),
                  for (final take in _moreTakes) _TakeCard(take: take),
                  if (hasMore)
                    Align(
                      alignment: Alignment.center,
                      child: TextButton.icon(
                        onPressed: _isLoadingMore
                            ? null
                            : () => _loadMore(
                                firstPage.items.length,
                                firstPage.totalPages,
                              ),
                        icon: _isLoadingMore
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.expand_more_rounded),
                        label: const Text('Показать ещё'),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          if (isLoggedIn) ...[
            TextField(
              controller: _controller,
              maxLength: 1000,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Написать тэйк об игре',
                errorText: _errorMessage,
                filled: true,
                fillColor: colorScheme.surface,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Опубликовать'),
              ),
            ),
          ] else
            Card(
              color: colorScheme.surface,
              child: ListTile(
                leading: const Icon(Icons.login_rounded),
                title: const Text('Войдите, чтобы написать тэйк'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/login'),
              ),
            ),
        ],
      ),
    );
  }
}

class _TakeCard extends StatelessWidget {
  const _TakeCard({required this.take});

  final Take take;

  @override
  Widget build(BuildContext context) {
    final metaStyle = Theme.of(context).textTheme.bodySmall;

    return Card(
      color: Theme.of(context).colorScheme.surface,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    take.author.displayName,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Text(
                  take.createdAt.length >= 10
                      ? take.createdAt.substring(0, 10)
                      : take.createdAt,
                  style: metaStyle,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(take.text),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.thumb_up_outlined, size: 16),
                const SizedBox(width: 4),
                Text('${take.likeCount}', style: metaStyle),
                const SizedBox(width: 16),
                const Icon(Icons.thumb_down_outlined, size: 16),
                const SizedBox(width: 4),
                Text('${take.dislikeCount}', style: metaStyle),
                const SizedBox(width: 16),
                const Icon(Icons.mode_comment_outlined, size: 16),
                const SizedBox(width: 4),
                Text('${take.commentCount}', style: metaStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
