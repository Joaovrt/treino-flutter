import 'package:first_flutter_application/core/errors/app_errors.dart';

import 'database_helper.dart';
import 'user_model.dart';

class UserDao {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<int> insertUser(UserModel user) async {
    final db = await _dbHelper.database;
    final existingUser = await getUserByEmail(user.email);
    if (existingUser != null) {
      throw ConflictError('Email already registered');
    }
    return await db.insert('users', user.toMap());
  }

  Future<UserModel?> authenticateUser(String email, String password) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }
}