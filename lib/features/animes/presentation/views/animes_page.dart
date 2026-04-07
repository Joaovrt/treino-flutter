import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/utils/season_utils.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_list_widget.dart';
import 'package:first_flutter_application/core/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_flutter_application/core/auth/presentation/cubits/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AnimesPage extends StatelessWidget {
  const AnimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();
    final trendingCubit = getIt<AnimesCubit>()..fetchAnimes(AnimeFilters(
      status: AnimeStatus.airing,
      orderBy: AnimeOrderBy.score,
      sort: AnimeSort.desc,
    ));
    final seasonsCubit = getIt<AnimesSeasonsCubit>()..fetchAnimes(AnimeSeasonFilters(
      year: SeasonUtils.getCurrentYear(),
      season: SeasonUtils.getCurrentSeason(),
      continuing: false,
    ));
    final topCubit = getIt<AnimesCubit>()..fetchAnimes(AnimeFilters(
      orderBy: AnimeOrderBy.score,
      sort: AnimeSort.desc,
    ));
    final popularCubit = getIt<AnimesCubit>()..fetchAnimes(AnimeFilters(
      orderBy: AnimeOrderBy.members,
      sort: AnimeSort.desc,
    ));
    final upcomingCubit = getIt<AnimesCubit>()..fetchAnimes(AnimeFilters(
      status: AnimeStatus.upcoming,
      orderBy: AnimeOrderBy.members,
      sort: AnimeSort.desc,
    ));

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authCubit),
        BlocProvider.value(value: trendingCubit),
        BlocProvider.value(value: seasonsCubit),
        BlocProvider.value(value: topCubit),
        BlocProvider.value(value: popularCubit),
        BlocProvider.value(value: upcomingCubit),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text('Animes', style: AppTypography.heading2),
          actions: [
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                if (state is Authenticated) {
                  return IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () => authCubit.logout(),
                  );
                } else {
                  return IconButton(
                    icon: const Icon(Icons.login),
                    onPressed: () => context.push('/login'),
                  );
                }
              },
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                BlocBuilder<AnimesCubit, AnimesState>(
                  bloc: trendingCubit,
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Trending Anime',
                      onRefresh: () => trendingCubit.refresh(),
                    );
                  },
                ),
                BlocBuilder<AnimesSeasonsCubit, AnimesState>(
                  bloc: seasonsCubit,
                  builder: (context, state) {
                    final season = SeasonUtils.getCurrentSeason();
                    final year = SeasonUtils.getCurrentYear();
                    final seasonName = StringUtils.capitalize(season.name);
                    final title = '$seasonName $year Anime';
                    return AnimeListWidget(state: state, title: title, onRefresh: () => seasonsCubit.refresh());
                  },
                ),
                BlocBuilder<AnimesCubit, AnimesState>(
                  bloc: topCubit,
                  builder: (context, state) {
                    return AnimeListWidget(state: state, title: 'Top Anime', onRefresh: () => topCubit.refresh());
                  },
                ),
                BlocBuilder<AnimesCubit, AnimesState>(
                  bloc: popularCubit,
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Popular Anime',
                      onRefresh: () => popularCubit.refresh(),
                    );
                  },
                ),
                BlocBuilder<AnimesCubit, AnimesState>(
                  bloc: upcomingCubit,
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Upcoming Anime',
                      onRefresh: () => upcomingCubit.refresh(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
