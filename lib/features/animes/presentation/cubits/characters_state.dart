import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';

abstract class CharactersState {}

class CharactersInitialState extends CharactersState {}

class CharactersLoadingState extends CharactersState {}

class CharactersLoadedState extends CharactersState {
  final List<CharacterEntity> characters;

  CharactersLoadedState(this.characters);
}

class CharactersErrorState extends CharactersState {
  final String message;

  CharactersErrorState(this.message);
}