import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_seasons_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesSeasonsCubit extends Cubit<AnimesState> {
  final GetAnimesSeasonsUseCase getAnimesSeasonsUseCase;

  List<AnimeEntity> _animes = [];
  int _currentPage = 0;
  bool _hasNextPage = false;
  AnimeSeasonFilters? _currentFilters;

  AnimesSeasonsCubit({required this.getAnimesSeasonsUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes(AnimeSeasonFilters filters) async {
    _currentFilters = filters;
    _currentPage = 1;
    _animes = [];
    emit(AnimesLoadingState());
    try {
      final animesResponse = await getAnimesSeasonsUseCase(_currentFilters!.copyWith(page: _currentPage));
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
      final animesResponse = await getAnimesSeasonsUseCase(_currentFilters!.copyWith(page: _currentPage));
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