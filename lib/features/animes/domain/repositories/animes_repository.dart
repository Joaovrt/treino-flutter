import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/episode_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/picture_entity.dart';

abstract class AnimesRepository {
  Future<AnimesResponseEntity> getAnimes(AnimeFilters? filters);
  Future<AnimesResponseEntity> getAnimesSeasons(AnimeSeasonFilters filters);
  Future<List<CharacterEntity>> getAnimesCharacters(int id);
  Future<List<EpisodeEntity>> getAnimesEpisodes(int id);
  Future<List<PictureEntity>> getAnimesPictures(int id);
}