import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesCubit extends Cubit<AnimesState> {
  final GetAnimesUseCase getAnimesUseCase;

  List<AnimeEntity> _animes = [];
  int _currentPage = 0;
  bool _hasNextPage = false;
  AnimeFilters? _currentFilters;

  AnimesCubit({required this.getAnimesUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes(AnimeFilters filters) async {
    _currentFilters = filters;
    _currentPage = 1;
    _animes = [];
    emit(AnimesLoadingState());
    try {
      final animesResponse = await getAnimesUseCase(_currentFilters!.copyWith(page: _currentPage));
      _animes.addAll(animesResponse.data);
      _hasNextPage = animesResponse.pagination.hasNextPage;
      emit(AnimesLoadedState(_animes, _hasNextPage, _currentPage));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }

  Future<void> loadMore() async {
    if (!_hasNextPage || _currentFilters == null) return;
    emit(AnimesLoadingMoreState(_animes));
    try {
      _currentPage++;
      final animesResponse = await getAnimesUseCase(_currentFilters!.copyWith(page: _currentPage));
      _animes.addAll(animesResponse.data);
      _hasNextPage = animesResponse.pagination.hasNextPage;
      emit(AnimesLoadedState(_animes, _hasNextPage, _currentPage));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }

  Future<void> refresh() async {
    if (_currentFilters != null) {
      await fetchAnimes(_currentFilters!);
    }
  }
}