import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

class AnimesFiltersState {
  final AnimeFilters appliedFilters;
  final AnimeFilters currentFilters;

  AnimesFiltersState({
    required this.appliedFilters,
    required this.currentFilters,
  });

  AnimesFiltersState copyWith({
    AnimeFilters? appliedFilters,
    AnimeFilters? currentFilters,
  }) {
    return AnimesFiltersState(
      appliedFilters: appliedFilters ?? this.appliedFilters,
      currentFilters: currentFilters ?? this.currentFilters,
    );
  }
}