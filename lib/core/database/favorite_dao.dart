import 'database_helper.dart';
import 'favorite_model.dart';

class FavoriteDao {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<List<FavoriteModel>> getFavoritesByUserId(String userId) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      'favorites',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
    return maps.map((map) => FavoriteModel.fromMap(map)).toList();
  }

  Future<void> toggleFavorite(String malId, String userId) async {
    final db = await _dbHelper.database;
    final existing = await db.query(
      'favorites',
      where: 'mal_id = ? AND user_id = ?',
      whereArgs: [malId, userId],
    );
    if (existing.isNotEmpty) {
      await db.delete(
        'favorites',
        where: 'mal_id = ? AND user_id = ?',
        whereArgs: [malId, userId],
      );
    } else {
      final favorite = FavoriteModel(malId: malId, userId: userId);
      await db.insert('favorites', favorite.toMap());
    }
  }
}