import 'package:first_flutter_application/features/animes/domain/entities/episode_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class GetAnimesEpisodesUseCase {
  final AnimesRepository repository;

  GetAnimesEpisodesUseCase({required this.repository});

  Future<List<EpisodeEntity>> call(int id) async {
    return await repository.getAnimesEpisodes(id);
  }
}