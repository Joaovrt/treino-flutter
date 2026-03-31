import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsFiltersDrawer extends StatelessWidget {
  final AnimeSeasonFilters defaultFilters;

  const AnimesSeasonsFiltersDrawer({super.key, required this.defaultFilters});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filters',
              style: AppTypography.heading1,
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
              buildWhen: (previous, current) =>
                  previous.currentFilters.year != current.currentFilters.year,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Year', style: AppTypography.label),
                    DropdownButton<int>(
                      value: state.currentFilters.year,
                      items: () {
                        final currentYear = DateTime.now().year;
                        final endYear = currentYear + 2;
                        final startYear = 1998;
                        final count = endYear - startYear + 1;
                        return List.generate(count, (index) => endYear - index)
                            .map(
                              (year) => DropdownMenuItem(
                                value: year,
                                child: Text(year.toString()),
                              ),
                            )
                            .toList();
                      }(),
                      onChanged: (value) => context
                          .read<AnimesSeasonsFiltersCubit>()
                          .updateYear(value!),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
              buildWhen: (previous, current) =>
                  previous.currentFilters.season !=
                  current.currentFilters.season,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Season', style: AppTypography.label),
                    DropdownButton<Season>(
                      value: state.currentFilters.season,
                      items: Season.values
                          .map(
                            (season) => DropdownMenuItem(
                              value: season,
                              child: Text(season.name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => context
                          .read<AnimesSeasonsFiltersCubit>()
                          .updateSeason(value!),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
              buildWhen: (previous, current) =>
                  previous.currentFilters.continuing !=
                  current.currentFilters.continuing,
              builder: (context, state) {
                return Row(
                  children: [
                    Text('Continuing', style: AppTypography.label),
                    Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: state.currentFilters.continuing,
                        onChanged: (value) => context
                            .read<AnimesSeasonsFiltersCubit>()
                            .updateContinuing(value),
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
              buildWhen: (previous, current) =>
                  previous.currentFilters.type != current.currentFilters.type,
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Type', style: AppTypography.label),
                    DropdownButton<AnimeType?>(
                      value: state.currentFilters.type,
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All')),
                        ...AnimeType.values.map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(type.name),
                          ),
                        ),
                      ],
                      onChanged: (value) => context
                          .read<AnimesSeasonsFiltersCubit>()
                          .updateType(value),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => context
                      .read<AnimesSeasonsFiltersCubit>()
                      .reset(defaultFilters),
                  child: const Text('Reset'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      context.read<AnimesSeasonsFiltersCubit>().apply(),
                  child: const Text('Apply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
