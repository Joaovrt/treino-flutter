import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class GetAnimesSeasonsUseCase {
  final AnimesRepository repository;

  GetAnimesSeasonsUseCase({required this.repository});

  Future<AnimesResponseEntity> call(AnimeSeasonFilters filters) async {
    return await repository.getAnimesSeasons(filters);
  }
}