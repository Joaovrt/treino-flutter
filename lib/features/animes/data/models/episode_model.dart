class EpisodeModel {
  final int malId;
  final String? url;
  final String title;
  final String? titleJapanese;
  final String? titleRomanji;
  final String? aired;
  final double? score;
  final bool filler;
  final bool recap;
  final String? forumUrl;

  EpisodeModel({
    required this.malId,
    this.url,
    required this.title,
    this.titleJapanese,
    this.titleRomanji,
    this.aired,
    this.score,
    required this.filler,
    required this.recap,
    this.forumUrl,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      malId: json['mal_id'] as int,
      url: json['url'] as String?,
      title: json['title'] as String,
      titleJapanese: json['title_japanese'] as String?,
      titleRomanji: json['title_romanji'] as String?,
      aired: json['aired'] as String?,
      score: json['score'] as double?,
      filler: json['filler'] as bool,
      recap: json['recap'] as bool,
      forumUrl: json['forum_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mal_id': malId,
      'url': url,
      'title': title,
      'title_japanese': titleJapanese,
      'title_romanji': titleRomanji,
      'aired': aired,
      'score': score,
      'filler': filler,
      'recap': recap,
      'forum_url': forumUrl,
    };
  }
}