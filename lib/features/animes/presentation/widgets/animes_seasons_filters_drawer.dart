import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsFiltersDrawer extends StatelessWidget {
  const AnimesSeasonsFiltersDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<AnimesSeasonsFiltersCubit, AnimesSeasonsFiltersState>(
          builder: (context, state) {
            final cubit = context.read<AnimesSeasonsFiltersCubit>();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filters', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                // Year Dropdown
                const Text('Year'),
                DropdownButton<int>(
                  value: state.currentFilters.year,
                  items: () {
                    final currentYear = DateTime.now().year;
                    final endYear = currentYear + 2;
                    final startYear = 1998;
                    final count = endYear - startYear + 1;
                    return List.generate(count, (index) => endYear - index)
                        .map((year) => DropdownMenuItem(value: year, child: Text(year.toString())))
                        .toList();
                  }(),
                  onChanged: (value) => cubit.updateYear(value!),
                ),
                const SizedBox(height: 16),
                // Season Dropdown
                const Text('Season'),
                DropdownButton<Season>(
                  value: state.currentFilters.season,
                  items: Season.values
                      .map((season) => DropdownMenuItem(value: season, child: Text(season.name)))
                      .toList(),
                  onChanged: (value) => cubit.updateSeason(value!),
                ),
                const SizedBox(height: 16),
                // Continuing Switch
                Row(
                  children: [
                    const Text('Continuing'),
                    Switch(
                      value: state.currentFilters.continuing,
                      onChanged: (value) => cubit.updateContinuing(value),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Type Dropdown
                const Text('Type'),
                DropdownButton<AnimeType?>(
                  value: state.currentFilters.type,
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
                    ...AnimeType.values.map((type) => DropdownMenuItem(value: type, child: Text(type.name))),
                  ],
                  onChanged: (value) => cubit.updateType(value),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => cubit.reset(),
                      child: const Text('Reset'),
                    ),
                    ElevatedButton(
                      onPressed: () => cubit.apply(),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}