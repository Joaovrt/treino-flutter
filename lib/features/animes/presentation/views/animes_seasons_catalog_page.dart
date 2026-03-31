import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/utils/season_utils.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_state.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_catalog_list_widget.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_seasons_filters_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsCatalogPage extends StatefulWidget {
  const AnimesSeasonsCatalogPage({super.key});

  @override
  State<AnimesSeasonsCatalogPage> createState() => _AnimesSeasonsCatalogPageState();
}

class _AnimesSeasonsCatalogPageState extends State<AnimesSeasonsCatalogPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final filters = AnimeSeasonFilters(season: SeasonUtils.getCurrentSeason(), year: SeasonUtils.getCurrentYear(), continuing: false);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<AnimesSeasonsCubit>()..fetchAnimes(filters),
        ),
        BlocProvider(
          create: (context) => AnimesSeasonsFiltersCubit(filters),
        ),
      ],
      child: BlocListener<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
        listenWhen: (previous, current) => previous.appliedFilters != current.appliedFilters,
        listener: (context, state) {
          context.read<AnimesSeasonsCubit>().fetchAnimes(state.appliedFilters);
          _scaffoldKey.currentState?.closeEndDrawer();
        },
        child: Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            title: BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
              builder: (context, state) => Text('${StringUtils.capitalize(state.appliedFilters.season.name)} ${state.appliedFilters.year} Animes', style: AppTypography.heading2),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ],
          ),
          endDrawer: AnimesSeasonsFiltersDrawer(defaultFilters: filters),
          body: BlocBuilder<AnimesSeasonsCubit, AnimesState>(
            builder: (context, state) => AnimesCatalogListWidget(
              state: state,
              onLoadMore: () => context.read<AnimesSeasonsCubit>().loadMore(),
              onRefresh: () => context.read<AnimesSeasonsCubit>().refresh(),
            ),
          ),
        ),
      ),
    );
  }
}
