import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpcomingAnimesCubit extends Cubit<AnimesState> {
  final GetAnimesUseCase getAnimesUseCase;

  UpcomingAnimesCubit({required this.getAnimesUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes() async {
    emit(AnimesLoadingState());
    try {
      final filters = AnimeFilters(
        status: AnimeStatus.upcoming,
        orderBy: AnimeOrderBy.members,
        sort: AnimeSort.desc,
      );
      final animes = await getAnimesUseCase(filters);
      emit(AnimesLoadedState(animes));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }
}