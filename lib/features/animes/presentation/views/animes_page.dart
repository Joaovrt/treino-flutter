import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/utils/season_utils.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/seasons_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/trending_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/top_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/popular_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/upcoming_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesPage extends StatelessWidget {
  const AnimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<TrendingAnimesCubit>()..fetchAnimes(),
        ),
        BlocProvider(
          create: (context) => getIt<SeasonsAnimesCubit>()..fetchAnimes(),
        ),
        BlocProvider(
          create: (context) => getIt<TopAnimesCubit>()..fetchAnimes(),
        ),
        BlocProvider(
          create: (context) => getIt<PopularAnimesCubit>()..fetchAnimes(),
        ),
        BlocProvider(
          create: (context) => getIt<UpcomingAnimesCubit>()..fetchAnimes(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Animes', style: TextStyle(fontWeight: FontWeight.bold))),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                BlocBuilder<TrendingAnimesCubit, AnimesState>(
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Trending Anime',
                    );
                  },
                ),
                BlocBuilder<SeasonsAnimesCubit, AnimesState>(
                  builder: (context, state) {
                    final season = SeasonUtils.getCurrentSeason();
                    final year = SeasonUtils.getCurrentYear();
                    final seasonName = StringUtils.capitalize(season.name);
                    final title = '$seasonName $year Anime';
                    return AnimeListWidget(state: state, title: title);
                  },
                ),
                BlocBuilder<TopAnimesCubit, AnimesState>(
                  builder: (context, state) {
                    return AnimeListWidget(state: state, title: 'Top Anime');
                  },
                ),
                BlocBuilder<PopularAnimesCubit, AnimesState>(
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Popular Anime',
                    );
                  },
                ),
                BlocBuilder<UpcomingAnimesCubit, AnimesState>(
                  builder: (context, state) {
                    return AnimeListWidget(
                      state: state,
                      title: 'Upcoming Anime',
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
