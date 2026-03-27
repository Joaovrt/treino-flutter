class CharacterEntity {
  final int malId;
  final String? image;
  final String name;
  final String role;
  final List<String> voiceActors;

  CharacterEntity({
    required this.malId,
    this.image,
    required this.name,
    required this.role,
    required this.voiceActors,
  });
}