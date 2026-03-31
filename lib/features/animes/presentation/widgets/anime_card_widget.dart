import 'package:first_flutter_application/core/colors/app_colors.dart';
import 'package:first_flutter_application/core/radius/app_radius.dart';
import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_poster_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class AnimeCardWidget extends StatelessWidget {
  final AnimeEntity anime;

  const AnimeCardWidget({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/anime-details', extra: anime),
      child: SizedBox(
        width: 165,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimePosterWidget(anime: anime),
            SizedBox(height: AppSpacing.sm),
            Text(
              anime.title,
              textAlign: TextAlign.left,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.subtitle,
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Icon(Icons.video_library, size: 16),
                SizedBox(width: AppSpacing.xs),
                Text(
                  anime.episodes != null && anime.episodes! > 0
                      ? NumberFormat(
                          '#,##0',
                          'pt_BR',
                        ).format(anime.episodes!)
                      : '?',
                ),
                Spacer(),
                Text(
                  NumberFormat(
                    '#,##0',
                    'pt_BR',
                  ).format(anime.members ?? 0),
                ),
                SizedBox(width: AppSpacing.xs),
                Icon(Icons.person, size: 16),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Text(
                  anime.aired != null && anime.aired != ''
                      ? DateFormat('dd/MM/yyyy', 'pt_BR').format(
                          DateTime.parse(anime.aired!),
                        )
                      : '?',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Spacer(),
                Text(
                  anime.status?.toString() ?? '',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 50),
              child: Wrap(
                spacing: 4,
                runSpacing: 4,
                children: anime.genres
                    .map(
                      (genre) => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                        color: AppColors.genreBadge,
                          borderRadius: BorderRadius.circular(
                            AppRadius.sm,
                          ),
                        ),
                        child: Text(
                          genre,
                          textAlign: TextAlign.center,
                          style: AppTypography.small.copyWith(
                            color: AppColors.background,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
