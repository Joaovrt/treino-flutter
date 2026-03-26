import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_seasons_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeasonsAnimesCatalogCubit extends Cubit<AnimesState> {
  final GetAnimesSeasonsUseCase getAnimesSeasonsUseCase;

  SeasonsAnimesCatalogCubit({required this.getAnimesSeasonsUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes(AnimeSeasonFilters filters) async {
    emit(AnimesLoadingState());
    try {
      final animesResponse = await getAnimesSeasonsUseCase(filters);
      emit(AnimesLoadedState(animesResponse));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }
}