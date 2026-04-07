import 'package:first_flutter_application/core/database/user_dao.dart';
import 'package:first_flutter_application/core/database/user_model.dart';
import 'package:first_flutter_application/core/errors/app_errors.dart';
import 'package:first_flutter_application/features/user/domain/entities/user.dart';

class UserRemoteDatasource {
  final UserDao userDao;

  UserRemoteDatasource(this.userDao);

  Future<UserEntity> login(String email, String password) async {
    final userModel = await userDao.authenticateUser(email, password);
    if (userModel != null) {
      return UserEntity(
        id: userModel.id.toString(),
        email: userModel.email,
      );
    } else {
      throw ConflictError('Invalid credentials');
    }
  }

  Future<UserEntity> register(String email, String password) async {
    final userModel = UserModel(email: email, password: password);
    final insertedId = await userDao.insertUser(userModel);

    return UserEntity(
      id: insertedId.toString(),
      email: email,
    );
  }
}