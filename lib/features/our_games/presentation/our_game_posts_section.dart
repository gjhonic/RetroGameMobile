import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../data/our_games_repository.dart';
import '../domain/our_game_post.dart';

const _typeLabels = {
  'info': 'Инфо',
  'update': 'Обновление',
  'patch': 'Патч',
  'announcement': 'Анонс',
};

/// Новости по своей игре (GET /api/our-game-posts?filters[game]=...).
/// Встраивается в `OurGameDetailScreen`.
class OurGamePostsSection extends ConsumerWidget {
  const OurGamePostsSection({required this.gameId, super.key});

  final int gameId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(ourGamePostsProvider(gameId));
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.campaign_rounded, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text('Новости', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 12),
        posts.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) => const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('Не удалось загрузить новости.'),
          ),
          data: (page) {
            if (page.items.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Пока нет новостей об этой игре'),
              );
            }
            return Column(
              children: [for (final post in page.items) _PostCard(post: post)],
            );
          },
        ),
      ],
    );
  }
}

/// Соотношение сторон картинки новости на бэкенде — 300×400 (портрет), уже
/// сильно уже 16:9 — `BoxFit.cover` обрезал бы её по бокам, поэтому
/// показываем целиком через `BoxFit.contain`.
const _postImageAspectRatio = 300 / 400;

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post});

  final OurGamePost post;

  @override
  Widget build(BuildContext context) {
    final imageUrl = AppConfig.resolveMediaUrl(post.imageUrl);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => _showPostDetails(context, post),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl != null)
              AspectRatio(
                aspectRatio: _postImageAspectRatio,
                child: ColoredBox(
                  color: Colors.black,
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _TypeBadge(type: post.type),
                      const Spacer(),
                      Text(
                        _formatDate(post.postedAt),
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(post.title, style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      children: _parseHtml(
                        post.shortDescription,
                        textTheme.bodyMedium ?? const TextStyle(),
                      ),
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (post.author?.nickname != null) ...[
                        Icon(
                          Icons.person_outline_rounded,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          post.author!.nickname!,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const Spacer(),
                      Text(
                        'Читать полностью',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Модалка с полным описанием новости. Карточка списка знает только
/// `shortDescription` — `fullDescription` есть лишь в детальном ответе
/// GET /api/our-game-posts/{id}, поэтому модалка сама его подгружает
/// (`ourGamePostDetailProvider`), показывая уже известные превью-поля, пока
/// запрос не завершился.
void _showPostDetails(BuildContext context, OurGamePost post) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) =>
          _PostDetailsBody(post: post, scrollController: scrollController),
    ),
  );
}

class _PostDetailsBody extends ConsumerWidget {
  const _PostDetailsBody({required this.post, required this.scrollController});

  final OurGamePost post;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(ourGamePostDetailProvider(post.id));
    final imageUrl = AppConfig.resolveMediaUrl(post.imageUrl);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        if (imageUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: _postImageAspectRatio,
              child: ColoredBox(
                color: Colors.black,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            _TypeBadge(type: post.type),
            const Spacer(),
            Text(
              _formatDate(post.postedAt),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(post.title, style: textTheme.headlineSmall),
        const SizedBox(height: 12),
        detail.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) => Text.rich(
            TextSpan(
              children: _parseHtml(
                post.shortDescription,
                textTheme.bodyMedium ?? const TextStyle(),
              ),
            ),
          ),
          data: (full) => Text.rich(
            TextSpan(
              children: _parseHtml(
                full.fullDescription,
                textTheme.bodyMedium ?? const TextStyle(),
              ),
            ),
          ),
        ),
        if (post.author?.nickname != null) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.person_outline_rounded,
                size: 16,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                post.author!.nickname!,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final String? type;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        _typeLabels[type] ?? 'Новость',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// "2026-08-17" -> "17.08.2026"; при неожиданном формате возвращает исходную
/// строку как есть.
String _formatDate(String iso) {
  final parts = iso.split('-');
  if (parts.length != 3) {
    return iso;
  }
  return '${parts[2]}.${parts[1]}.${parts[0]}';
}

final _htmlTagPattern = RegExp(r'<(/?)(p|strong|b|br\s*/?)\s*>');
const _htmlEntities = {
  '&amp;': '&',
  '&lt;': '<',
  '&gt;': '>',
  '&quot;': '"',
  '&#39;': "'",
  '&nbsp;': ' ',
};

/// Минимальный разбор HTML из `shortDescription` (только `<p>`, `<strong>`/
/// `<b>`, `<br>` — бэкенд другого не отдаёт) в список `TextSpan` — без
/// внешнего пакета вроде flutter_html ради пары тегов.
List<InlineSpan> _parseHtml(String html, TextStyle baseStyle) {
  final boldStyle = baseStyle.copyWith(fontWeight: FontWeight.w700);
  final spans = <InlineSpan>[];
  var lastIndex = 0;
  var bold = false;
  var pendingBreak = false;

  void addText(String raw) {
    var text = raw;
    _htmlEntities.forEach((entity, value) {
      text = text.replaceAll(entity, value);
    });
    if (text.isEmpty) {
      return;
    }
    if (pendingBreak && spans.isNotEmpty) {
      spans.add(const TextSpan(text: '\n\n'));
    }
    pendingBreak = false;
    spans.add(TextSpan(text: text, style: bold ? boldStyle : baseStyle));
  }

  for (final match in _htmlTagPattern.allMatches(html)) {
    addText(html.substring(lastIndex, match.start));
    final closing = match.group(1) == '/';
    final tag = match.group(2)!.toLowerCase();
    if (tag == 'p') {
      if (closing) {
        pendingBreak = true;
      }
    } else if (tag.startsWith('br')) {
      spans.add(const TextSpan(text: '\n'));
    } else {
      bold = !closing;
    }
    lastIndex = match.end;
  }
  addText(html.substring(lastIndex));

  return spans;
}
