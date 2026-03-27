import 'package:first_flutter_application/features/animes/data/datasources/animes_remote_datasource.dart';
import 'package:first_flutter_application/features/animes/data/mappers/animes_response_mapper.dart';
import 'package:first_flutter_application/features/animes/data/mappers/character_mapper.dart';
import 'package:first_flutter_application/features/animes/data/mappers/episode_mapper.dart';
import 'package:first_flutter_application/features/animes/data/mappers/picture_mapper.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/character_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/episode_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/picture_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class AnimesRepositoryImpl implements AnimesRepository {
  final AnimesRemoteDatasource remoteDatasource;

  AnimesRepositoryImpl({required this.remoteDatasource});

  @override
  Future<AnimesResponseEntity> getAnimes(AnimeFilters? filters) async {
    final animesResponseModel = await remoteDatasource.getAnimes(filters);
    return AnimesResponseMapper.toEntity(animesResponseModel);
  }

  @override
  Future<AnimesResponseEntity> getAnimesSeasons(AnimeSeasonFilters filters) async {
    final animesResponseModel = await remoteDatasource.getAnimesSeasons(filters);
    return AnimesResponseMapper.toEntity(animesResponseModel);
  }

  @override
  Future<List<CharacterEntity>> getAnimesCharacters(int id) async {
    final characterModels = await remoteDatasource.getAnimesCharacters(id);
    return characterModels.map((model) => CharacterMapper.toEntity(model)).toList();
  }

  @override
  Future<List<EpisodeEntity>> getAnimesEpisodes(int id) async {
    final episodesModels = await remoteDatasource.getAnimesEpisodes(id);
    return episodesModels.map((model) => EpisodeMapper.toEntity(model)).toList();
  }

  @override
  Future<List<PictureEntity>> getAnimesPictures(int id) async {
    final picturesModels = await remoteDatasource.getAnimesPictures(id);
    return picturesModels.map((model) => PictureMapper.toEntity(model)).toList();
  }
}