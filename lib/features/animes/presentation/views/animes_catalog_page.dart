import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_filters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_filters_state.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_catalog_list_widget.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_filters_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesCatalogPage extends StatefulWidget {
  final String type;

  const AnimesCatalogPage({super.key, required this.type});

  @override
  State<AnimesCatalogPage> createState() => _AnimesCatalogPageState();
}

class _AnimesCatalogPageState extends State<AnimesCatalogPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  AnimeFilters _getFiltersForType(String type) {
    switch (type) {
      case 'trending':
        return AnimeFilters(
          orderBy: AnimeOrderBy.score,
          sort: AnimeSort.desc,
          status: AnimeStatus.airing,
        );
      case 'top':
        return AnimeFilters(
          orderBy: AnimeOrderBy.score,
          sort: AnimeSort.desc,
        );
      case 'popular':
        return AnimeFilters(
          orderBy: AnimeOrderBy.members,
          sort: AnimeSort.desc,
        );
      case 'upcoming':
        return AnimeFilters(
          status: AnimeStatus.upcoming,
          orderBy: AnimeOrderBy.members,
          sort: AnimeSort.desc,
        );
      default:
        return AnimeFilters();
    }
  }

  @override
  Widget build(BuildContext context) {
    final defaultFilters = _getFiltersForType(widget.type);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<AnimesCubit>()..fetchAnimes(defaultFilters),
        ),
        BlocProvider(
          create: (context) => AnimesFiltersCubit(defaultFilters),
        ),
      ],
      child: BlocListener<AnimesFiltersCubit, AnimesFiltersState>(
        listenWhen: (previous, current) => previous.appliedFilters != current.appliedFilters,
        listener: (context, state) {
          context.read<AnimesCubit>().fetchAnimes(state.appliedFilters);
          _scaffoldKey.currentState?.closeEndDrawer();
        },
        child: Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            title: Text('${StringUtils.capitalize(widget.type)} Animes', style: AppTypography.heading2),
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ],
          ),
          endDrawer: AnimesFiltersDrawer(defaultFilters: defaultFilters),
          body: BlocBuilder<AnimesCubit, AnimesState>(
            builder: (context, state) => AnimesCatalogListWidget(
              state: state,
              onLoadMore: () => context.read<AnimesCubit>().loadMore(),
              onRefresh: () => context.read<AnimesCubit>().refresh(),
            ),
          ),
        ),
      ),
    );
  }
}
