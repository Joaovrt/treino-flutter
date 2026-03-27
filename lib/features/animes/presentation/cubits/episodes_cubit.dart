import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_episodes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/episodes_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EpisodesCubit extends Cubit<EpisodesState> {
  final GetAnimesEpisodesUseCase getAnimesEpisodesUseCase;

  EpisodesCubit({required this.getAnimesEpisodesUseCase}) : super(EpisodesInitialState());

  Future<void> getEpisodes(int id) async {
    emit(EpisodesLoadingState());
    try {
      final episodes = await getAnimesEpisodesUseCase(id);
      emit(EpisodesLoadedState(episodes));
    } catch (e) {
      emit(EpisodesErrorState(e.toString()));
    }
  }
}