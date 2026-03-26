import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_seasons_usecase.dart';
import 'package:first_flutter_application/features/animes/domain/utils/season_utils.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeasonsAnimesCubit extends Cubit<AnimesState> {
  final GetAnimesSeasonsUseCase getAnimesSeasonsUseCase;

  SeasonsAnimesCubit({required this.getAnimesSeasonsUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes() async {
    emit(AnimesLoadingState());
    try {
      final currentYear = SeasonUtils.getCurrentYear();
      final currentSeason = SeasonUtils.getCurrentSeason();
      
      final filters = AnimeSeasonFilters(
        year: currentYear,
        season: currentSeason,
        continuing: false,
      );
      final animesResponse = await getAnimesSeasonsUseCase(filters);
      emit(AnimesLoadedState(animesResponse));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }
}