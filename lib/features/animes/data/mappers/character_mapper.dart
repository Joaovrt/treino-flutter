import 'package:first_flutter_application/features/animes/data/models/character_model.dart';
import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';

class CharacterMapper {
  static CharacterEntity toEntity(CharacterModel model) {
    return CharacterEntity(
      malId: model.character.malId,
      image: model.character.images?.jpg?.imageUrl,
      name: model.character.name,
      role: model.role,
      voiceActors: model.voiceActors.map((va) => va.person.name).toList(),
    );
  }
}