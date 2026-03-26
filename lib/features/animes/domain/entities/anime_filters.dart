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
      if (type != null) 'type': type!.value,
      if (page != null) 'page': page.toString(),
    };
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
}