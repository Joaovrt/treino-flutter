import 'package:first_flutter_application/core/storage/secure_storage.dart';

class LoginAuthUsecase {
  final SecureStorage secureStorage;

  LoginAuthUsecase(this.secureStorage);

  Future<void> call(String userId) async {
    await secureStorage.saveUserId(userId);
  }
}
