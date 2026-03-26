enum AnimeType {
  tv('tv'),
  movie('movie'),
  ova('ova'),
  special('special'),
  ona('ona'),
  music('music'),
  cm('cm'),
  pv('pv'),
  tvSpecial('tv_special');

  const AnimeType(this.value);
  final String value;
}

enum AnimeStatus {
  airing('airing'),
  complete('complete'),
  upcoming('upcoming');

  const AnimeStatus(this.value);
  final String value;
}

enum AnimeOrderBy {
  title('title'),
  startDate('start_date'),
  endDate('end_date'),
  episodes('episodes'),
  score('score'),
  rank('rank'),
  members('members');

  const AnimeOrderBy(this.value);
  final String value;
}

enum AnimeSort {
  desc('desc'),
  asc('asc');

  const AnimeSort(this.value);
  final String value;
}

enum Season {
  spring('spring'),
  summer('summer'),
  fall('fall'),
  winter('winter');

  const Season(this.value);
  final String value;
}

class AnimeSeasonFilters {
  final int year;
  final Season season;
  final bool continuing;
  final AnimeType? type;
  final int? page;

  AnimeSeasonFilters({
    required this.year,
    required this.season,
    required this.continuing,
    this.type,
    this.page = 1,
  });

  Map<String, dynamic> toQueryParams() {
    return {
      'continuing': continuing.toString(),
      if (type != null) 'filter': type!.value,
      if (page != null) 'page': page.toString(),
    };
  }

  AnimeSeasonFilters copyWith({
    int? year,
    Season? season,
    bool? continuing,
    AnimeType? type,
    int? page,
  }) {
    return AnimeSeasonFilters(
      year: year ?? this.year,
      season: season ?? this.season,
      continuing: continuing ?? this.continuing,
      type: type ?? this.type,
      page: page ?? this.page,
    );
  }
}

class AnimeFilters {
  final String? q;
  final AnimeType? type;
  final double? minScore;
  final double? maxScore;
  final AnimeStatus? status;
  final AnimeOrderBy? orderBy;
  final AnimeSort? sort;
  final String? startDate;
  final String? endDate;
  final int? page;

  AnimeFilters({
    this.q,
    this.type,
    this.minScore,
    this.maxScore,
    this.status,
    this.orderBy,
    this.sort,
    this.startDate,
    this.endDate,
    this.page = 1,
  });

  Map<String, dynamic> toQueryParams() {
    return {
      if (q != null) 'q': q,
      if (type != null) 'type': type!.value,
      if (minScore != null) 'min_score': minScore.toString(),
      if (maxScore != null) 'max_score': maxScore.toString(),
      if (status != null) 'status': status!.value,
      if (orderBy != null) 'order_by': orderBy!.value,
      if (sort != null) 'sort': sort!.value,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (page != null) 'page': page.toString(),
    };
  }

  AnimeFilters copyWith({
    String? q,
    AnimeType? type,
    double? minScore,
    double? maxScore,
    AnimeStatus? status,
    AnimeOrderBy? orderBy,
    AnimeSort? sort,
    String? startDate,
    String? endDate,
    int? page,
  }) {
    return AnimeFilters(
      q: q ?? this.q,
      type: type ?? this.type,
      minScore: minScore ?? this.minScore,
      maxScore: maxScore ?? this.maxScore,
      status: status ?? this.status,
      orderBy: orderBy ?? this.orderBy,
      sort: sort ?? this.sort,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      page: page ?? this.page,
    );
  }
}