import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../takes/domain/take.dart';
import '../../takes/domain/take_author.dart';
import 'activity_type_badge.dart';
import 'relative_time.dart';

/// Карточка «написал тэйк» в ленте активности: тип, игра, текст, автор и
/// время. Тап открывает игру, о которой тэйк.
class TakeActivityCard extends StatelessWidget {
  const TakeActivityCard({
    required this.take,
    required this.authorAvatarUrl,
    super.key,
  });

  final Take take;
  final String? authorAvatarUrl;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/games/${take.game.slug}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ActivityTypeBadge(
                    icon: Icons.forum_rounded,
                    label: 'Тэйк',
                    color: colorScheme.primary,
                  ),
                  const Spacer(),
                  Icon(
                    Icons.videogame_asset_rounded,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      take.game.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(take.text, style: textTheme.bodyMedium),
              const SizedBox(height: 12),
              Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: colorScheme.surfaceContainerHighest,
                    backgroundImage: authorAvatarUrl != null
                        ? CachedNetworkImageProvider(authorAvatarUrl!)
                        : null,
                    child: authorAvatarUrl == null
                        ? Icon(
                            Icons.person_rounded,
                            size: 14,
                            color: colorScheme.onSurfaceVariant,
                          )
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      take.author.displayName,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    formatRelativeTime(DateTime.parse(take.createdAt)),
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
