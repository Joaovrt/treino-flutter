class EpisodeEntity {
  final int malId;
  final String title;
  final String? aired;
  final double? score;
  final bool filler;
  final bool recap;

  EpisodeEntity({
    required this.malId,
    required this.title,
    this.aired,
    this.score,
    required this.filler,
    required this.recap,
  });
}