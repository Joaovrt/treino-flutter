import 'package:first_flutter_application/features/animes/data/datasources/animes_remote_datasource.dart';
import 'package:first_flutter_application/features/animes/data/mappers/anime_mapper.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class AnimesRepositoryImpl implements AnimesRepository {
  final AnimesRemoteDatasource remoteDatasource;

  AnimesRepositoryImpl({required this.remoteDatasource});

  @override
  Future<List<AnimeEntity>> getAnimes(AnimeFilters? filters) async {
    final animeModels = await remoteDatasource.getAnimes(filters);
    return animeModels.map((model) => AnimeMapper.toEntity(model)).toList();
  }

  @override
  Future<List<AnimeEntity>> getAnimesSeasons(AnimeSeasonFilters filters) async {
    final animeModels = await remoteDatasource.getAnimesSeasons(filters);
    return animeModels.map((model) => AnimeMapper.toEntity(model)).toList();
  }

}