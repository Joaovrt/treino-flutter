import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';

abstract class AnimesRepository {
  Future<AnimesResponseEntity> getAnimes(AnimeFilters? filters);
  Future<AnimesResponseEntity> getAnimesSeasons(AnimeSeasonFilters filters);
}