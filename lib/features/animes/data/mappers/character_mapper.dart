import 'package:first_flutter_application/features/animes/data/models/character_model.dart';
import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';

extension CharacterMapper on CharacterModel {
  CharacterEntity toEntity() {
    return CharacterEntity(
      malId: character.malId,
      image: character.images?.jpg?.imageUrl,
      name: character.name,
      role: role,
      voiceActors: voiceActors.map((va) => va.person.name).toList(),
    );
  }
}