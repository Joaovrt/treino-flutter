import '../../domain/entities/anime_entity.dart';
import '../../domain/entities/anime_types.dart';
import '../models/anime_model.dart';

class AnimeMapper {
  static AnimeEntity toEntity(AnimeModel model) {
    return AnimeEntity(
      malId: model.malId,
      title: model.titles.firstWhere(
        (t) => t.type == 'Default',
        orElse: () => AnimeTitle(type: 'Default', title: 'No title'),
      ).title,
      image: model.images.jpg?.imageUrl ?? 'https://placehold.net/default.png',
      type: model.type,
      episodes: model.episodes,
      status: model.status,
      aired: model.aired?.from ?? '',
      score: model.score,
      rank: model.rank,
      members: model.members,
      genres: model.genres.map((e) => e.name).toList(),
      source: model.source,
      ended: model.aired?.to ?? '',
      duration: model.duration,
      rating: model.rating,
      synopsis: model.synopsis,
      background: model.background,
      year: model.year,
      season: model.season,
      broadcast: model.broadcast?.string,
      producers: model.producers.map((e) => e.name).toList(),
      licensors: model.licensors.map((e) => e.name).toList(),
      studios: model.studios.map((e) => e.name).toList(),
      demographics: model.demographics.map((e) => e.name).toList(),
    );
  }
}