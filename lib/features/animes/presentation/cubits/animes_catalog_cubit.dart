import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimesCatalogCubit extends Cubit<AnimesState> {
  final GetAnimesUseCase getAnimesUseCase;

  AnimesCatalogCubit({required this.getAnimesUseCase}) : super(AnimesInitialState());

  Future<void> fetchAnimes(AnimeFilters filters) async {
    emit(AnimesLoadingState());
    try {
      final animesResponse = await getAnimesUseCase(filters);
      emit(AnimesLoadedState(animesResponse));
    } catch (e) {
      emit(AnimesErrorState(e.toString()));
    }
  }
}