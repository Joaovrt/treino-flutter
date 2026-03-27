import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_pictures.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/pictures_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PicturesCubit extends Cubit<PicturesState> {
  final GetAnimesPicturesUseCase getAnimesPicturesUseCase;

  PicturesCubit({required this.getAnimesPicturesUseCase}) : super(PicturesInitialState());

  Future<void> getPictures(int id) async {
    emit(PicturesLoadingState());
    try {
      final pictures = await getAnimesPicturesUseCase(id);
      emit(PicturesLoadedState(pictures));
    } catch (e) {
      emit(PicturesErrorState(e.toString()));
    }
  }
}