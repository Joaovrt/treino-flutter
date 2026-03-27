import 'anime_types.dart';

class AnimeEntity {
	final int malId;
	final String title;
	final String image;
	final AnimeType? type;
	final int? episodes;
	final AnimeStatus? status;
	final String? aired;
	final double? score;
	final int? rank;
	final int? members;
	final List<String> genres;
  final String? source;
  final String? ended;
  final String? duration;
  final AnimeRating? rating;
  final String? synopsis;
  final String? background;
  final AnimeSeason? season;
	final int? year;
  final String? broadcast;
  final List<String> producers;
  final List<String> licensors;
  final List<String> studios;
  final List<String> demographics;

	AnimeEntity({
		required this.malId,
		required this.title,
		required this.image,
		this.type,
		this.episodes,
		this.status,
		this.aired,
		this.score,
		this.rank,
		this.members,
		required this.genres,
    this.source,
    this.ended,
    this.duration,
    this.rating,
    this.synopsis,
    this.background,
    this.season,
    this.year,
    this.broadcast,
    required this.producers,
    required this.licensors,
    required this.studios,
    required this.demographics,
	});
}