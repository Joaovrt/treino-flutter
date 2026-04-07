import 'package:first_flutter_application/features/user/domain/entities/user.dart';
import 'package:first_flutter_application/features/user/domain/repositories/user_repository.dart';

class RegisterUsecase {
  final UserRepository repository;

  RegisterUsecase(this.repository);

  Future<UserEntity> call(String email, String password, String confirmPassword) {
    return repository.register(email, password, confirmPassword);
  }
}