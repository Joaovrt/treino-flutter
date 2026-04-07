import 'package:first_flutter_application/features/user/domain/entities/user.dart';

abstract class UserRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register(String email, String password, String confirmPassword);
}