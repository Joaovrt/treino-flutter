import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_characters_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/characters_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final GetAnimesCharactersUseCase getAnimesCharactersUseCase;

  CharactersCubit({required this.getAnimesCharactersUseCase}) : super(CharactersInitialState());

  Future<void> getCharacters(int id) async {
    emit(CharactersLoadingState());
    try {
      final characters = await getAnimesCharactersUseCase(id);
      emit(CharactersLoadedState(characters));
    } catch (e) {
      emit(CharactersErrorState(e.toString()));
    }
  }
}