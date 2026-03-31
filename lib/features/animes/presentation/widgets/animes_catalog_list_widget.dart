import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_card_widget.dart';
import 'package:flutter/material.dart';

class AnimesCatalogListWidget extends StatefulWidget {
  final AnimesState state;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;

  const AnimesCatalogListWidget({super.key, required this.state, required this.onLoadMore, required this.onRefresh});

  @override
  State<AnimesCatalogListWidget> createState() => _AnimesCatalogListWidgetState();
}

class _AnimesCatalogListWidgetState extends State<AnimesCatalogListWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.state is AnimesLoadingState) {
      return const Center(child: CircularProgressIndicator());
    } else if (widget.state is AnimesLoadedState || widget.state is AnimesLoadingMoreState) {
      final animes = widget.state is AnimesLoadedState
          ? (widget.state as AnimesLoadedState).animes
          : (widget.state as AnimesLoadingMoreState).animes;
      final isLoadingMore = widget.state is AnimesLoadingMoreState;

      return RefreshIndicator(
        onRefresh: widget.onRefresh,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(AppSpacing.sm),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 375.0,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final anime = animes[index];
                    return AnimeCardWidget(anime: anime);
                  },
                  childCount: animes.length,
                ),
              ),
            ),
            if (isLoadingMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + AppSpacing.md,
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),
      );
    } else if (widget.state is AnimesErrorState) {
      return Center(child: Text((widget.state as AnimesErrorState).message));
    } else {
      return const SizedBox.shrink();
    }
  }
}
