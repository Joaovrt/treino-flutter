import '../../domain/entities/anime_types.dart';

class AnimeModel {
	final int malId;
	final String url;
	final AnimeImages images;
	final Trailer? trailer;
	final bool approved;
	final List<AnimeTitle> titles;
	final AnimeType? type;
	final String? source;
	final int? episodes;
	final AnimeStatus? status;
	final bool airing;
	final Aired? aired;
	final String? duration;
	final AnimeRating? rating;
	final double? score;
	final int? scoredBy;
	final int? rank;
	final int? popularity;
	final int? members;
	final int? favorites;
	final String? synopsis;
	final String? background;
	final AnimeSeason? season;
	final int? year;
	final Broadcast? broadcast;
	final List<MalUrl> producers;
	final List<MalUrl> licensors;
	final List<MalUrl> studios;
	final List<MalUrl> genres;
	final List<MalUrl> explicitGenres;
	final List<MalUrl> themes;
	final List<MalUrl> demographics;

	AnimeModel({
		required this.malId,
		required this.url,
		required this.images,
		this.trailer,
		required this.approved,
		required this.titles,
		this.type,
		this.source,
		this.episodes,
		this.status,
		required this.airing,
		this.aired,
		this.duration,
		this.rating,
		this.score,
		this.scoredBy,
		this.rank,
		this.popularity,
		this.members,
		this.favorites,
		this.synopsis,
		this.background,
		this.season,
		this.year,
		this.broadcast,
		required this.producers,
		required this.licensors,
		required this.studios,
		required this.genres,
		required this.explicitGenres,
		required this.themes,
		required this.demographics,
	});

	factory AnimeModel.fromJson(Map<String, dynamic> json) {
		return AnimeModel(
			malId: json['mal_id'],
			url: json['url'],
			images: AnimeImages.fromJson(json['images'] ?? {}),
			trailer: json['trailer'] != null ? Trailer.fromJson(json['trailer']) : null,
			approved: json['approved'] ?? false,
			titles: (json['titles'] as List? ?? []).map((e) => AnimeTitle.fromJson(e)).toList(),
			type: AnimeTypeExtension.fromString(json['type']),
			source: json['source'],
			episodes: json['episodes'],
			status: AnimeStatusExtension.fromString(json['status']),
			airing: json['airing'] ?? false,
			aired: json['aired'] != null ? Aired.fromJson(json['aired']) : null,
			duration: json['duration'],
			rating: AnimeRatingExtension.fromString(json['rating']),
			score: (json['score'] is int) ? (json['score'] as int).toDouble() : json['score'],
			scoredBy: json['scored_by'],
			rank: json['rank'],
			popularity: json['popularity'],
			members: json['members'],
			favorites: json['favorites'],
			synopsis: json['synopsis'],
			background: json['background'],
			season: AnimeSeasonExtension.fromString(json['season']),
			year: json['year'],
			broadcast: json['broadcast'] != null ? Broadcast.fromJson(json['broadcast']) : null,
			producers: (json['producers'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			licensors: (json['licensors'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			studios: (json['studios'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			genres: (json['genres'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			explicitGenres: (json['explicit_genres'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			themes: (json['themes'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
			demographics: (json['demographics'] as List? ?? []).map((e) => MalUrl.fromJson(e)).toList(),
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'mal_id': malId,
			'url': url,
			'images': images.toJson(),
			'trailer': trailer?.toJson(),
			'approved': approved,
			'titles': titles.map((e) => e.toJson()).toList(),
			'type': type?.toString(),
			'source': source,
			'episodes': episodes,
			'status': status?.toString(),
			'airing': airing,
			'aired': aired?.toJson(),
			'duration': duration,
			'rating': rating?.toString(),
			'score': score,
			'scored_by': scoredBy,
			'rank': rank,
			'popularity': popularity,
			'members': members,
			'favorites': favorites,
			'synopsis': synopsis,
			'background': background,
			'season': season?.toString(),
			'year': year,
			'broadcast': broadcast?.toJson(),
			'producers': producers.map((e) => e.toJson()).toList(),
			'licensors': licensors.map((e) => e.toJson()).toList(),
			'studios': studios.map((e) => e.toJson()).toList(),
			'genres': genres.map((e) => e.toJson()).toList(),
			'explicit_genres': explicitGenres.map((e) => e.toJson()).toList(),
			'themes': themes.map((e) => e.toJson()).toList(),
			'demographics': demographics.map((e) => e.toJson()).toList(),
		};
	}
}