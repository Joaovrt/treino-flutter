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
	});
}