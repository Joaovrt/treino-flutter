import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class GetAnimesCharactersUseCase {
  final AnimesRepository repository;

  GetAnimesCharactersUseCase({required this.repository});

  Future<List<CharacterEntity>> call(int id) async {
    return await repository.getAnimesCharacters(id);
  }
}