import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';

abstract class AnimesState {}

class AnimesInitialState extends AnimesState {}

class AnimesLoadingState extends AnimesState {}

class AnimesLoadedState extends AnimesState {
  final List<AnimeEntity> animes;
  final bool hasNextPage;
  final int currentPage;

  AnimesLoadedState(this.animes, this.hasNextPage, this.currentPage);
}

class AnimesLoadingMoreState extends AnimesState {
  final List<AnimeEntity> animes;

  AnimesLoadingMoreState(this.animes);
}

class AnimesErrorState extends AnimesState {
  final String message;

  AnimesErrorState(this.message);
}