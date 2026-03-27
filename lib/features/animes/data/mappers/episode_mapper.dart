import '../../domain/entities/episode_entity.dart';
import '../models/episode_model.dart';

class EpisodeMapper {
  static EpisodeEntity toEntity(EpisodeModel model) {
    return EpisodeEntity(
      malId: model.malId,
      title: model.title,
      aired: model.aired,
      score: model.score,
      filler: model.filler,
      recap: model.recap,
    );
  }
}