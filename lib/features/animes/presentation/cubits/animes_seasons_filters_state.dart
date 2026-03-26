import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

class AnimesSeasonsFiltersState {
  final AnimeSeasonFilters appliedFilters;
  final AnimeSeasonFilters currentFilters;

  AnimesSeasonsFiltersState({
    required this.appliedFilters,
    required this.currentFilters,
  });

  AnimesSeasonsFiltersState copyWith({
    AnimeSeasonFilters? appliedFilters,
    AnimeSeasonFilters? currentFilters,
  }) {
    return AnimesSeasonsFiltersState(
      appliedFilters: appliedFilters ?? this.appliedFilters,
      currentFilters: currentFilters ?? this.currentFilters,
    );
  }
}