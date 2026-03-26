enum AnimeType {
	tv,
	movie,
	ova,
	special,
	ona,
	music,
	cm,
	pv,
	tvSpecial,
	unknown;

	@override
	String toString() {
		switch (this) {
			case tv:
				return 'TV';
			case movie:
				return 'Movie';
			case ova:
				return 'OVA';
			case special:
				return 'Special';
			case ona:
				return 'ONA';
			case music:
				return 'Music';
			case cm:
				return 'CM';
			case pv:
				return 'PV';
			case tvSpecial:
				return 'TV Special';
			case unknown:
				return 'Unknown';
		}
	}
}

extension AnimeTypeExtension on AnimeType {
	static AnimeType? fromString(String? value) {
		switch (value) {
			case 'TV':
				return AnimeType.tv;
			case 'Movie':
				return AnimeType.movie;
			case 'OVA':
				return AnimeType.ova;
			case 'Special':
				return AnimeType.special;
			case 'ONA':
				return AnimeType.ona;
			case 'Music':
				return AnimeType.music;
			case 'CM':
				return AnimeType.cm;
			case 'PV':
				return AnimeType.pv;
			case 'TV Special':
				return AnimeType.tvSpecial;
			case null:
				return null;
			default:
				return AnimeType.unknown;
		}
	}
}

enum AnimeStatus {
	finishedAiring,
	currentlyAiring,
	notYetAired,
	unknown;

	@override
	String toString() {
		switch (this) {
			case finishedAiring:
				return 'Finished Airing';
			case currentlyAiring:
				return 'Currently Airing';
			case notYetAired:
				return 'Not yet aired';
			case unknown:
				return 'Unknown';
		}
	}
}

extension AnimeStatusExtension on AnimeStatus {
	static AnimeStatus? fromString(String? value) {
		switch (value) {
			case 'Finished Airing':
				return AnimeStatus.finishedAiring;
			case 'Currently Airing':
				return AnimeStatus.currentlyAiring;
			case 'Not yet aired':
				return AnimeStatus.notYetAired;
			case null:
				return null;
			default:
				return AnimeStatus.unknown;
		}
	}
}

class AnimeImages {
	final AnimeImageType? jpg;
	final AnimeImageType? webp;

	AnimeImages({this.jpg, this.webp});

	factory AnimeImages.fromJson(Map<String, dynamic> json) {
		return AnimeImages(
			jpg: json['jpg'] != null ? AnimeImageType.fromJson(json['jpg']) : null,
			webp: json['webp'] != null ? AnimeImageType.fromJson(json['webp']) : null,
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'jpg': jpg?.toJson(),
			'webp': webp?.toJson(),
		};
	}
}

class AnimeImageType {
	final String? imageUrl;
	final String? smallImageUrl;
	final String? largeImageUrl;

	AnimeImageType({this.imageUrl, this.smallImageUrl, this.largeImageUrl});

	factory AnimeImageType.fromJson(Map<String, dynamic> json) {
		return AnimeImageType(
			imageUrl: json['image_url'],
			smallImageUrl: json['small_image_url'],
			largeImageUrl: json['large_image_url'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'image_url': imageUrl,
			'small_image_url': smallImageUrl,
			'large_image_url': largeImageUrl,
		};
	}
}

class Trailer {
	final String? youtubeId;
	final String? url;
	final String? embedUrl;

	Trailer({this.youtubeId, this.url, this.embedUrl});

	factory Trailer.fromJson(Map<String, dynamic> json) {
		return Trailer(
			youtubeId: json['youtube_id'],
			url: json['url'],
			embedUrl: json['embed_url'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'youtube_id': youtubeId,
			'url': url,
			'embed_url': embedUrl,
		};
	}
}

class AnimeTitle {
	final String type;
	final String title;

	AnimeTitle({required this.type, required this.title});

	factory AnimeTitle.fromJson(Map<String, dynamic> json) {
		return AnimeTitle(
			type: json['type'],
			title: json['title'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'type': type,
			'title': title,
		};
	}
}

class Aired {
	final String? from;
	final String? to;
	final AiredProp? prop;
	final String? string;

	Aired({this.from, this.to, this.prop, this.string});

	factory Aired.fromJson(Map<String, dynamic> json) {
		return Aired(
			from: json['from'],
			to: json['to'],
			prop: json['prop'] != null ? AiredProp.fromJson(json['prop']) : null,
			string: json['string'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'from': from,
			'to': to,
			'prop': prop?.toJson(),
			'string': string,
		};
	}
}

class AiredProp {
	final AiredDate? from;
	final AiredDate? to;
	final String? string;

	AiredProp({this.from, this.to, this.string});

	factory AiredProp.fromJson(Map<String, dynamic> json) {
		return AiredProp(
			from: json['from'] != null ? AiredDate.fromJson(json['from']) : null,
			to: json['to'] != null ? AiredDate.fromJson(json['to']) : null,
			string: json['string'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'from': from?.toJson(),
			'to': to?.toJson(),
			'string': string,
		};
	}
}

class AiredDate {
	final int? day;
	final int? month;
	final int? year;

	AiredDate({this.day, this.month, this.year});

	factory AiredDate.fromJson(Map<String, dynamic> json) {
		return AiredDate(
			day: json['day'],
			month: json['month'],
			year: json['year'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'day': day,
			'month': month,
			'year': year,
		};
	}
}

class Broadcast {
	final String? day;
	final String? time;
	final String? timezone;
	final String? string;

	Broadcast({this.day, this.time, this.timezone, this.string});

	factory Broadcast.fromJson(Map<String, dynamic> json) {
		return Broadcast(
			day: json['day'],
			time: json['time'],
			timezone: json['timezone'],
			string: json['string'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'day': day,
			'time': time,
			'timezone': timezone,
			'string': string,
		};
	}
}

class MalUrl {
	final int malId;
	final String type;
	final String name;
	final String url;

	MalUrl({required this.malId, required this.type, required this.name, required this.url});

	factory MalUrl.fromJson(Map<String, dynamic> json) {
		return MalUrl(
			malId: json['mal_id'],
			type: json['type'],
			name: json['name'],
			url: json['url'],
		);
	}

	Map<String, dynamic> toJson() {
		return {
			'mal_id': malId,
			'type': type,
			'name': name,
			'url': url,
		};
	}
}

enum AnimeRating {
	gAllAges,
	pgChildren,
	pg13Teens13OrOlder,
	r17PlusViolenceProfanity,
	rPlusMildNudity,
	unknown;

	@override
	String toString() {
		switch (this) {
			case gAllAges:
				return 'G - All Ages';
			case pgChildren:
				return 'PG - Children';
			case pg13Teens13OrOlder:
				return 'PG-13 - Teens 13 or older';
			case r17PlusViolenceProfanity:
				return 'R - 17+ (violence & profanity)';
			case rPlusMildNudity:
				return 'R+ - Mild Nudity';
			case unknown:
				return 'Unknown';
		}
	}
}

extension AnimeRatingExtension on AnimeRating {
	static AnimeRating? fromString(String? value) {
		switch (value) {
			case 'G - All Ages':
				return AnimeRating.gAllAges;
			case 'PG - Children':
				return AnimeRating.pgChildren;
			case 'PG-13 - Teens 13 or older':
				return AnimeRating.pg13Teens13OrOlder;
			case 'R - 17+ (violence & profanity)':
				return AnimeRating.r17PlusViolenceProfanity;
			case 'R+ - Mild Nudity':
				return AnimeRating.rPlusMildNudity;
			case null:
				return null;
			default:
				return AnimeRating.unknown;
		}
	}
}

enum AnimeSeason {
	summer,
	winter,
	spring,
	fall,
	unknown;

	@override
	String toString() {
		switch (this) {
			case summer:
				return 'summer';
			case winter:
				return 'winter';
			case spring:
				return 'spring';
			case fall:
				return 'fall';
			case unknown:
				return 'Unknown';
		}
	}
}

extension AnimeSeasonExtension on AnimeSeason {
	static AnimeSeason? fromString(String? value) {
		switch (value) {
			case 'summer':
				return AnimeSeason.summer;
			case 'winter':
				return AnimeSeason.winter;
			case 'spring':
				return AnimeSeason.spring;
			case 'fall':
				return AnimeSeason.fall;
			case null:
				return null;
			default:
				return AnimeSeason.unknown;
		}
	}
}