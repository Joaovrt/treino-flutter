import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';
import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class GetAnimesUseCase {
  final AnimesRepository repository;

  GetAnimesUseCase({required this.repository});

  Future<AnimesResponseEntity> call(AnimeFilters? filters) async {
    return await repository.getAnimes(filters);
  }
}