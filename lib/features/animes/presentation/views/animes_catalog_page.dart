import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:first_flutter_application/core/utils/string_utils.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/animes_catalog_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesCatalogPage extends StatelessWidget {
  final String type;

  const AnimesCatalogPage({super.key, required this.type});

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
    final filters = _getFiltersForType(type);

    return BlocProvider(
      create: (context) => getIt<AnimesCubit>()..fetchAnimes(filters),
      child: Scaffold(
        appBar: AppBar(title: Text('${StringUtils.capitalize(type)} Animes', style: const TextStyle(fontWeight: FontWeight.bold))),
        body: BlocBuilder<AnimesCubit, AnimesState>(
          builder: (context, state) => AnimesCatalogListWidget(
            state: state,
            onLoadMore: () => context.read<AnimesCubit>().loadMore(),
          ),
        ),
      ),
    );
  }
}
