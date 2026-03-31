import 'package:first_flutter_application/core/colors/app_colors.dart';
import 'package:first_flutter_application/core/radius/app_radius.dart';
import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AnimePosterWidget extends StatelessWidget {
  final AnimeEntity anime;

  const AnimePosterWidget({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: Image.network(
            anime.image,
            height: 220,
            width: 165,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: AppSpacing.sm,
          left: AppSpacing.sm,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.typeBadge,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              anime.type?.toString().toUpperCase() ?? '',
              style: AppTypography.caption.copyWith(
                color: AppColors.background,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Positioned(
          top: AppSpacing.sm,
          right: AppSpacing.sm,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.scoreBackground,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.star,
                  color: AppColors.accent,
                  size: 16,
                ),
                SizedBox(width: AppSpacing.xs),
                Text(
                  anime.score != null
                      ? anime.score!.toStringAsFixed(2)
                      : 'N/A',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.background,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: AppSpacing.xxl,
          right: AppSpacing.sm,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.rankBadge,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              anime.rank != null
                  ? '# ${NumberFormat('#,##0', 'pt_BR').format(anime.rank!)}'
                  : '# ?',
              style: AppTypography.caption.copyWith(
                color: AppColors.background,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
