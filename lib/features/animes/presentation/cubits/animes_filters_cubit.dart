import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_filters_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesFiltersCubit extends Cubit<AnimesFiltersState> {
  AnimesFiltersCubit(AnimeFilters initialFilters)
      : super(AnimesFiltersState(
          appliedFilters: initialFilters,
          currentFilters: initialFilters,
        ));

  void updateQ(String? q) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(q: q),
    ));
  }

  void updateType(AnimeType? type) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(type: type),
    ));
  }

  void updateMinScore(double? minScore) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(minScore: minScore),
    ));
  }

  void updateMaxScore(double? maxScore) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(maxScore: maxScore),
    ));
  }

  void updateStatus(AnimeStatus? status) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(status: status),
    ));
  }

  void updateOrderBy(AnimeOrderBy? orderBy) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(orderBy: orderBy),
    ));
  }

  void updateSort(AnimeSort? sort) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(sort: sort),
    ));
  }

  void updateStartDate(String? startDate) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(startDate: startDate),
    ));
  }

  void updateEndDate(String? endDate) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(endDate: endDate),
    ));
  }

  void updatePage(int? page) {
    emit(state.copyWith(
      currentFilters: state.currentFilters.copyWith(page: page),
    ));
  }

  void reset(AnimeFilters defaultFilters) {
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