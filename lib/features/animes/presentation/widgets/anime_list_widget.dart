import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AnimeListWidget extends StatelessWidget {
  final AnimesState state;
  final String title;
  final Future<void> Function() onRefresh;

  const AnimeListWidget({super.key, required this.state, required this.title, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final header = Padding(
      padding: EdgeInsets.only(left: AppSpacing.md, right: AppSpacing.xs, top: AppSpacing.sm, bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              if (title == 'Trending Anime') {
                context.push('/catalog/trending');
              } else if (title == 'Top Anime') {
                context.push('/catalog/top');
              } else if (title == 'Popular Anime') {
                context.push('/catalog/popular');
              } else if (title == 'Upcoming Anime') {
                context.push('/catalog/upcoming');
              } else if (title.contains('Anime')) {
                context.push('/seasons-catalog');
              }
            },
            child: Row(
              children: [
                Text(
                  title,
                  style: AppTypography.heading2,
                ),
                if (state is! AnimesLoadingState) ...[
                  IconButton(
                    onPressed: onRefresh,
                    icon: Icon(Icons.refresh, size: 18),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              ],
            ),
          ),
          InkWell(
            onTap: () {
              if (title == 'Trending Anime') {
                context.push('/catalog/trending');
              } else if (title == 'Top Anime') {
                context.push('/catalog/top');
              } else if (title == 'Popular Anime') {
                context.push('/catalog/popular');
              } else if (title == 'Upcoming Anime') {
                context.push('/catalog/upcoming');
              } else if (title.contains('Anime')) {
                context.push('/seasons-catalog');
              }
            },
            child: Row(
              children: [
                Text('View All'),
                Icon(Icons.chevron_right),
              ],
            ),
          ),
        ],
      ),
    );

    Widget content;
    if (state is AnimesLoadingState) {
      content = SizedBox(
        height: 375,
        child: const Center(child: CircularProgressIndicator()),
      );
    } else if (state is AnimesLoadedState) {
      final loadedState = state as AnimesLoadedState;
      content = SizedBox(
        height: 375,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
          itemCount: loadedState.animes.length,
          separatorBuilder: (context, index) => SizedBox(width: AppSpacing.md),
          itemBuilder: (context, index) {
            final anime = loadedState.animes[index];
            return AnimeCardWidget(anime: anime);
          },
        ),
      );
    } else if (state is AnimesErrorState) {
      final errorState = state as AnimesErrorState;
      content = SizedBox(
        height: 375,
        child: Center(
          child: Text(
            errorState.message,
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      content = const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        content,
      ],
    );
  }
}
