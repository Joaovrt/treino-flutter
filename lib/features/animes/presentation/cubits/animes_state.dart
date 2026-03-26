import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';

abstract class AnimesState {}

class AnimesInitialState extends AnimesState {}

class AnimesLoadingState extends AnimesState {}

class AnimesLoadedState extends AnimesState {
  final List<AnimeEntity> animes;

  AnimesLoadedState(this.animes);
}

class AnimesErrorState extends AnimesState {
  final String message;

  AnimesErrorState(this.message);
}