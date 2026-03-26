import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/utils/season_utils.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_catalog_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsCatalogPage extends StatelessWidget {
  const AnimesSeasonsCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final season = SeasonUtils.getCurrentSeason();
    final year = SeasonUtils.getCurrentYear();
    final filters = AnimeSeasonFilters(season: season, year: year, continuing: false);

    return BlocProvider(
      create: (context) => getIt<AnimesSeasonsCubit>()..fetchAnimes(filters),
      child: Scaffold(
        appBar: AppBar(title: Text('${StringUtils.capitalize(season.name)} $year Animes', style: const TextStyle(fontWeight: FontWeight.bold))),
        body: BlocBuilder<AnimesSeasonsCubit, AnimesState>(
          builder: (context, state) => AnimesCatalogListWidget(
            state: state,
            onLoadMore: () => context.read<AnimesSeasonsCubit>().loadMore(),
          ),
        ),
      ),
    );
  }
}
