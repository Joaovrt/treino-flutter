import 'package:first_flutter_application/features/user/domain/entities/user.dart';
import 'package:first_flutter_application/features/user/domain/repositories/user_repository.dart';

class LoginUsecase {
  final UserRepository repository;

  LoginUsecase(this.repository);

  Future<UserEntity> call(String email, String password) {
    return repository.login(email, password);
  }
}