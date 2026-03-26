import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

abstract class AnimesRepository {
  Future<List<AnimeEntity>> getAnimes(AnimeFilters? filters);
  Future<List<AnimeEntity>> getAnimesSeasons(AnimeSeasonFilters filters);
}