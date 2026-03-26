import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_filters_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsFiltersCubit extends Cubit<AnimesSeasonsFiltersState> {
  AnimesSeasonsFiltersCubit(AnimeSeasonFilters initialFilters)
      : super(AnimesSeasonsFiltersState(
          appliedFilters: initialFilters,
          currentFilters: initialFilters,
        ));

  void updateYear(int year) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(year: year),
    ));
  }

  void updateSeason(Season season) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(season: season),
    ));
  }

  void updateContinuing(bool continuing) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(continuing: continuing),
    ));
  }

  void updateType(AnimeType? type) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(type: type),
    ));
  }

  void reset(AnimeSeasonFilters defaultFilters) {
    emit(state.copyWith(
      currentFilters: defaultFilters,
    ));
  }

  void apply() {
    emit(state.copyWith(
      appliedFilters: state.currentFilters,
    ));
  }
}