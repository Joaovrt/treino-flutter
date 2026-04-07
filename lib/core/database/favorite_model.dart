class FavoriteModel {
  final int? id;
  final String malId;
  final String userId;

  FavoriteModel({
    this.id,
    required this.malId,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mal_id': malId,
      'user_id': userId,
    };
  }

  factory FavoriteModel.fromMap(Map<String, dynamic> map) {
    return FavoriteModel(
      id: map['id'],
      malId: map['mal_id'],
      userId: map['user_id'],
    );
  }
}