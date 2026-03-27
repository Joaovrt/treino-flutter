import 'package:first_flutter_application/features/animes/domain/entities/episode_entity.dart';

abstract class EpisodesState {}

class EpisodesInitialState extends EpisodesState {}

class EpisodesLoadingState extends EpisodesState {}

class EpisodesLoadedState extends EpisodesState {
  final List<EpisodeEntity> episodes;

  EpisodesLoadedState(this.episodes);
}

class EpisodesErrorState extends EpisodesState {
  final String message;

  EpisodesErrorState(this.message);
}